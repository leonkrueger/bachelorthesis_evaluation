from collections import defaultdict, deque
from enum import Enum
from math import isnan
from typing import Any

from numpy import average

from util.evaluation.evaluation import Evaluation


class EvaluationType(Enum):
    F1_SCORE = ("f1_score", "F1 Score")
    PRECISION = ("precision", "Precision")
    RECALL = ("recall", "Recall")


class F1Score(Evaluation):
    def __init__(
        self,
        strict_score: bool = True,
        include_null_values: bool = True,
        evaluation_type: EvaluationType = EvaluationType.F1_SCORE,
        allow_normalization: bool = False,
    ):
        """
        Creates an object for calculating the database F1 score.

        Parameters
        ----------
        strict_score : bool, optional
            Default is `True`. If `True`, the column mappings are chosen in a way that all columns of a gold standard tables are mapped to columns of a single result table. If `False`, the column mappings are chosen in a way that each column of a gold standard table is mapped to the best matching column of any result table.
        include_null_values : bool, optional
            Default is `True`. If `True`, null values in the result tables are included in the evaluation by considering them false positives. If `False`, null values are ignored.
        evaluation_type : EvaluationType, optional
            Default is `EvaluationType.F1_SCORE`. The type of evaluation to perform. Can be `EvaluationType.F1_SCORE`, `EvaluationType.PRECISION`, or `EvaluationType.RECALL`.
        allow_normalization : bool, optional
            Default is `False`. Can only be `True`if `strict_score` is `True`. If `True`, it requires `foreign_keys` to be provided. If `True`, the strict score is softened such that the columns of a gold standard table can be mapped to different result tables, if these tables can be joined on a foreign key. This allows to evaluate the correctness of the resulting database if the system is allowed to normalize the database schema.
        """
        if allow_normalization and not strict_score:
            raise ValueError(
                "Normalization can only be allowed if strict_score is True."
            )
        self.strict_score = strict_score
        self.include_null_values = include_null_values
        self.evaluation_type = evaluation_type
        self.allow_normalization = allow_normalization

    def get_filename(self) -> str:
        null_string = "_null" if self.include_null_values else ""
        strict_string = "_strict" if self.strict_score else ""
        return self.evaluation_type.value[0] + null_string + strict_string

    def get_y_label(self) -> str:
        return self.evaluation_type.value[1]

    def calculate(
        self,
        results: dict[str, list[list[str]]],
        gold_standard: dict[str, list[list[str]]],
        foreign_keys: list[dict[str, Any]] | None = None,
        result_columns: dict[str, list[str]] | None = None,
    ) -> Any:
        """Calculates the average over scores for all gold standard tables. Foreign keys and result_columns are only used if `allow_normalization` is `True`."""
        if self.allow_normalization:
            if foreign_keys is None:
                raise ValueError(
                    "foreign_keys must be provided when allow_normalization is True."
                )
            if foreign_keys and result_columns is None:
                raise ValueError(
                    "result_columns must be provided when allow_normalization is True and foreign_keys are provided."
                )

        normalized_results = {
            table_name: [[self._normalize(value) for value in row] for row in table]
            for table_name, table in results.items()
        }
        keyed_results = {
            table_name: (table, [self._row_key(row) for row in table])
            for table_name, table in normalized_results.items()
        }
        if self.allow_normalization and foreign_keys:
            candidate_results = self._build_joined_results(
                keyed_results, foreign_keys, result_columns
            )
        else:
            candidate_results = keyed_results

        gold_standard = {
            table_name: [[self._normalize(value) for value in row] for row in table]
            for table_name, table in gold_standard.items()
        }

        table_scores = [
            self._calculate_gs_table_score(gs_table, candidate_results)
            for gs_table in gold_standard.values()
        ]

        # We ignore tables with no relevant data
        return average([score for score in table_scores if not isnan(score)])

    def _normalize(self, value):
        """Reduces a value to its base SQLite affinity equivalent (Integer if possible, else Float, else String)."""
        if isinstance(value, str):
            val_str = value.strip()

            # 1. Try exact integer first.
            # (We do this before float to prevent precision loss on massive numbers)
            try:
                return int(val_str)
            except ValueError:
                pass

            # 2. Try float. (This catches decimals and cases like '5.0')
            try:
                val_float = float(val_str)
                # If the float has no fractional part (e.g., 5.0), reduce it down to an int (5)
                if val_float.is_integer():
                    return int(val_float)
                return val_float
            except ValueError:
                # 3. Not a number. Return the stripped string.
                return val_str

        elif isinstance(value, float):
            # If the database gave us a float like 5.0, reduce it to int 5
            if value.is_integer():
                return int(value)
            return value

        # Integers, None (NULL), and booleans remain exactly as they are
        return value

    def _consider_value(self, value: str) -> bool:
        return (
            value is not None
            and not (isinstance(value, (int, float)) and isnan(value))
            and value != "None"
            and value != "nan"
        )

    def _calculate_gs_table_score(
        self,
        gs_table: list[list[str]],
        results: dict[str, tuple[list[list[str]], list[tuple]]],
        foreign_keys: list[dict[str, Any]] | None = None,
        result_columns: dict[str, list[str]] | None = None,
    ) -> float:
        """Calculates the aggregated result over scores for all columns of a gold standard table"""
        valid_gs_columns = [
            gs_column_index
            for gs_column_index in range(len(gs_table[0]) if len(gs_table) > 0 else 0)
            if any(self._consider_value(gs_row[gs_column_index]) for gs_row in gs_table)
        ]
        if not valid_gs_columns:
            return float("nan")

        if self.allow_normalization:
            candidate_results = (
                self._build_joined_results(results, foreign_keys, result_columns)
                if foreign_keys
                else results
            )
            return self._calculate_strict_gs_table_score(
                gs_table, candidate_results, valid_gs_columns
            )
        elif self.strict_score:
            return self._calculate_strict_gs_table_score(
                gs_table, results, valid_gs_columns
            )
        else:
            return average(
                [
                    self._calculate_gs_column_score(gs_column_index, gs_table, results)
                    for gs_column_index in valid_gs_columns
                ]
            )

    def _calculate_strict_gs_table_score(
        self,
        gs_table: list[list[str]],
        results: dict[str, tuple[list[list[str]], list[tuple]]],
        valid_gs_columns: list[int],
    ) -> float:
        """Calculates the maximum table-level average score across all candidate result tables."""
        table_averages = [
            average(
                [
                    self._calculate_strict_gs_column_r_table_score(
                        gs_column_index, gs_table, r_table, r_keys
                    )
                    for gs_column_index in valid_gs_columns
                ]
            )
            for r_table, r_keys in results.values()
        ]
        return max(table_averages) if len(table_averages) > 0 else 0.0

    def _calculate_gs_column_score(
        self,
        gs_column_index: int,
        gs_table: list[list[str]],
        results: dict[str, tuple[list[list[str]], list[tuple]]],
    ) -> float:
        """Calculates the maximum of scores for the combinations of this gold standard column
        with all columns in the result database"""
        scores = [
            self._calculate_gs_r_column_score(
                gs_column_index, gs_table, r_column_index, r_table, r_keys
            )
            for r_table, r_keys in results.values()
            for r_column_index in range(len(r_table[0]) if len(r_table) > 0 else 0)
            if any([self._consider_value(r_row[r_column_index]) for r_row in r_table])
        ]
        return max(scores) if len(scores) > 0 else 0.0

    def _calculate_strict_gs_column_r_table_score(
        self,
        gs_column_index: int,
        gs_table: list[list[str]],
        r_table: list[list[str]],
        r_keys: list[tuple],
    ) -> float:
        """Calculates the maximum score for the combination of a gold average column and result table"""
        f1_scores = [
            self._calculate_gs_r_column_score(
                gs_column_index, gs_table, r_column_index, r_table, r_keys
            )
            for r_column_index in range(len(r_table[0]) if len(r_table) > 0 else 0)
            if any([self._consider_value(r_row[r_column_index]) for r_row in r_table])
        ]
        return max(f1_scores) if len(f1_scores) > 0 else 0.0

    def _calculate_gs_r_column_score(
        self,
        gs_column_index: int,
        gs_table: list[list[str]],
        r_column_index: int,
        r_table: list[list[str]],
        r_keys: list[tuple],
    ) -> float:
        """Calculates the score for a specific combination of gold average and result column"""
        gs_keys = [self._row_key(gs_row) for gs_row in gs_table]

        if self.allow_normalization:
            tp, fn, matched_count = self._count_matches_normalized(
                gs_column_index, gs_table, gs_keys, r_column_index, r_table, r_keys
            )
        else:
            tp, fn = self._count_matches_exact(
                gs_column_index, gs_table, gs_keys, r_column_index, r_table, r_keys
            )
            matched_count = tp

        recall = tp / (tp + fn) if (tp + fn) > 0 else 0.0
        if self.evaluation_type == EvaluationType.RECALL:
            return recall

        fp = self._count_false_positives(
            gs_table, gs_keys, r_column_index, r_table, r_keys, matched_count
        )
        precision = tp / (tp + fp) if (tp + fp) > 0 else 0.0
        if self.evaluation_type == EvaluationType.PRECISION:
            return precision

        if precision == 0 and recall == 0:
            return 0
        return 2 * precision * recall / (precision + recall)

    def _count_matches_exact(
        self,
        gs_column_index: int,
        gs_table: list[list[str]],
        gs_keys: list[tuple],
        r_column_index: int,
        r_table: list[list[str]],
        r_keys: list[tuple],
    ) -> tuple[int, int]:
        """Counts TP and FN requiring exact row-key equality."""
        r_rows_by_key: dict[tuple, list[list[str]]] = defaultdict(list)
        for r_row, r_key in zip(r_table, r_keys):
            r_rows_by_key[r_key].append(r_row)

        tp, fn = 0, 0
        for gs_row, gs_key in zip(gs_table, gs_keys):
            if not self._consider_value(gs_row[gs_column_index]):
                continue
            candidates = r_rows_by_key.get(gs_key, ())
            if any(
                gs_row[gs_column_index] == r_row[r_column_index] for r_row in candidates
            ):
                tp += 1
            else:
                fn += 1
        return tp, fn

    def _count_matches_normalized(
        self,
        gs_column_index: int,
        gs_table: list[list[str]],
        gs_keys: list[tuple],
        r_column_index: int,
        r_table: list[list[str]],
        r_keys: list[tuple],
    ) -> tuple[int, int, int]:
        """Counts TP, FN, and distinct matched result rows using subset/superset row matching."""
        r_rows_by_value: dict[Any, list[tuple[int, tuple]]] = defaultdict(list)
        for r_idx, (r_row, r_key) in enumerate(zip(r_table, r_keys)):
            val = r_row[r_column_index]
            if self._consider_value(val):
                r_rows_by_value[val].append((r_idx, r_key))

        tp, fn = 0, 0
        matched_r_indices: set[int] = set()
        for gs_row, gs_key in zip(gs_table, gs_keys):
            gs_val = gs_row[gs_column_index]
            if not self._consider_value(gs_val):
                continue

            matching_r_idx: int | None = None
            for r_idx, r_key in r_rows_by_value.get(gs_val, ()):
                if r_table[r_idx][r_column_index] == gs_val and self._keys_match(
                    gs_key, r_key
                ):
                    if r_idx not in matched_r_indices:
                        matching_r_idx = r_idx
                        break
                    if matching_r_idx is None:
                        matching_r_idx = r_idx

            if matching_r_idx is not None:
                tp += 1
                matched_r_indices.add(matching_r_idx)
            else:
                fn += 1
        return tp, fn, len(matched_r_indices)

    def _count_false_positives(
        self,
        gs_table: list[list[str]],
        gs_keys: list[tuple],
        r_column_index: int,
        r_table: list[list[str]],
        r_keys: list[tuple],
        matched_count: int,
    ) -> int:
        """Counts false positives in the result column after subtracting matched rows."""
        if not self.include_null_values:
            fp = sum(
                1 for r_row in r_table if self._consider_value(r_row[r_column_index])
            )
            return max(0, fp - matched_count) if self.allow_normalization else fp - matched_count

        null_gs_keys = {
            gs_key
            for gs_row, gs_key in zip(gs_table, gs_keys)
            if any(not self._consider_value(v) for v in gs_row)
        }
        fp = 0
        for r_row, r_key in zip(r_table, r_keys):
            if self._consider_value(r_row[r_column_index]):
                fp += 1
            elif self.allow_normalization:
                if not any(
                    self._keys_match(r_key, null_gs_key)
                    for null_gs_key in null_gs_keys
                ):
                    fp += 1
            elif r_key not in null_gs_keys:
                fp += 1
        return max(0, fp - matched_count) if self.allow_normalization else fp - matched_count

    def _build_joined_results(
        self,
        results: dict[str, tuple[list[list[str]], list[tuple]]],
        foreign_keys: list[dict[str, Any]],
        result_columns: dict[str, list[str]] | None,
    ) -> dict[str, tuple[list[list[str]], list[tuple]]]:
        """Builds candidate tables by joining result tables along foreign keys alongside unjoined tables."""
        joined_results = dict(results)
        if not foreign_keys or result_columns is None:
            return joined_results

        active_tables, adj = self._build_fk_adjacency(
            results, foreign_keys, result_columns
        )
        queue: deque[
            tuple[frozenset[str], frozenset[int], list[list[Any]], dict[str, int], int]
        ] = deque()
        visited_states: set[tuple[frozenset[str], frozenset[int]]] = set()
        attempted_transitions: set[
            tuple[frozenset[str], frozenset[int], int, str]
        ] = set()

        for table_name, (rows, _, cols) in active_tables.items():
            if table_name not in adj:
                continue
            visited_states.add((frozenset({table_name}), frozenset()))
            queue.append(
                (frozenset({table_name}), frozenset(), rows, {table_name: 0}, len(cols))
            )

        while queue:
            tables_set, used_fk_ids, cur_rows, col_offsets, cur_width = queue.popleft()
            for anchor_table in tables_set:
                for fk_idx, next_table, anchor_col_indices, next_col_indices in adj[
                    anchor_table
                ]:
                    if next_table in tables_set:
                        continue
                    new_tables_set = tables_set | {next_table}
                    new_fk_ids = used_fk_ids | {fk_idx}
                    state_key = (new_tables_set, new_fk_ids)
                    if state_key in visited_states:
                        continue

                    transition_key = (tables_set, used_fk_ids, fk_idx, next_table)
                    if transition_key in attempted_transitions:
                        continue
                    attempted_transitions.add(transition_key)

                    next_rows, _, next_cols = active_tables[next_table]
                    cur_join_indices = [
                        col_offsets[anchor_table] + idx for idx in anchor_col_indices
                    ]
                    joined_rows = self._hash_join(
                        cur_rows, cur_join_indices, next_rows, next_col_indices
                    )
                    if not joined_rows:
                        continue

                    visited_states.add(state_key)
                    joined_keys = [self._row_key(row) for row in joined_rows]
                    new_col_offsets = {**col_offsets, next_table: cur_width}
                    new_width = cur_width + len(next_cols)

                    join_name = "__joined__" + "__".join(sorted(new_tables_set))
                    if join_name in joined_results:
                        join_name = (
                            f"{join_name}__{'_'.join(map(str, sorted(new_fk_ids)))}"
                        )
                    joined_results[join_name] = (joined_rows, joined_keys)
                    queue.append(
                        (
                            new_tables_set,
                            new_fk_ids,
                            joined_rows,
                            new_col_offsets,
                            new_width,
                        )
                    )

        return joined_results

    def _build_fk_adjacency(
        self,
        results: dict[str, tuple[list[list[str]], list[tuple]]],
        foreign_keys: list[dict[str, Any]],
        result_columns: dict[str, list[str]],
    ) -> tuple[
        dict[str, tuple[list[list[str]], list[tuple], list[str]]],
        dict[str, list[tuple[int, str, list[int], list[int]]]],
    ]:
        """Resolves result tables, column names, and undirected foreign-key edges."""
        lower_cols_map = {
            self._extract_table_name(k).lower(): v for k, v in result_columns.items()
        }
        active_tables: dict[str, tuple[list[list[str]], list[tuple], list[str]]] = {}
        lower_table_map: dict[str, str] = {}
        for result_key, (rows, keys) in results.items():
            table_name = self._extract_table_name(result_key)
            cols = result_columns.get(result_key)
            if cols is None:
                cols = result_columns.get(table_name)
            if cols is None:
                cols = lower_cols_map.get(table_name.lower())
            if rows and cols:
                active_tables[table_name] = (rows, keys, cols)
                lower_table_map[table_name.lower()] = table_name

        adj: dict[str, list[tuple[int, str, list[int], list[int]]]] = defaultdict(list)
        for fk_idx, fk in enumerate(foreign_keys):
            src_raw = fk.get("table_name")
            dst_raw = fk.get("referenced_table_name") or fk.get("reference_table_name")
            src_col_names = fk.get("column_names") or []
            dst_col_names = (
                fk.get("referenced_column_names")
                or fk.get("reference_column_names")
                or []
            )
            if (
                not src_raw
                or not dst_raw
                or not src_col_names
                or len(src_col_names) != len(dst_col_names)
            ):
                continue

            src_table = (
                src_raw
                if src_raw in active_tables
                else lower_table_map.get(src_raw.lower())
            )
            dst_table = (
                dst_raw
                if dst_raw in active_tables
                else lower_table_map.get(dst_raw.lower())
            )
            if not src_table or not dst_table or src_table == dst_table:
                continue

            src_indices = self._resolve_column_indices(
                active_tables[src_table][2], src_col_names
            )
            dst_indices = self._resolve_column_indices(
                active_tables[dst_table][2], dst_col_names
            )
            if src_indices is None or dst_indices is None:
                continue

            adj[src_table].append((fk_idx, dst_table, src_indices, dst_indices))
            adj[dst_table].append((fk_idx, src_table, dst_indices, src_indices))

        return active_tables, adj

    def _hash_join(
        self,
        left_rows: list[list[Any]],
        left_join_indices: list[int],
        right_rows: list[list[Any]],
        right_join_indices: list[int],
    ) -> list[list[Any]]:
        """Performs an inner equijoin between two tables, ignoring NULL join keys."""
        right_index: dict[tuple, list[list[Any]]] = defaultdict(list)
        for r_row in right_rows:
            if any(idx >= len(r_row) for idx in right_join_indices):
                continue
            j_key = tuple(r_row[idx] for idx in right_join_indices)
            if all(self._consider_value(v) for v in j_key):
                right_index[j_key].append(r_row)

        if not right_index:
            return []

        joined_rows: list[list[Any]] = []
        for l_row in left_rows:
            if any(idx >= len(l_row) for idx in left_join_indices):
                continue
            j_key = tuple(l_row[idx] for idx in left_join_indices)
            if not all(self._consider_value(v) for v in j_key):
                continue
            for r_row in right_index.get(j_key, ()):
                joined_rows.append(l_row + r_row)
        return joined_rows

    def _extract_table_name(self, table_key: str) -> str:
        """Extracts the table name from a raw name or a 'SELECT * FROM ...' query key."""
        stripped = table_key.strip()
        upper = stripped.upper()
        if upper.startswith("SELECT ") and " FROM " in upper:
            from_idx = upper.index(" FROM ") + len(" FROM ")
            rest = stripped[from_idx:].strip()
            if rest.endswith(";"):
                rest = rest[:-1].strip()
            if len(rest) >= 2 and rest[0] == rest[-1] and rest[0] in ('"', "'", "`"):
                rest = rest[1:-1]
            return rest
        return stripped

    def _resolve_column_indices(
        self, table_columns: list[str], target_columns: list[str]
    ) -> list[int] | None:
        """Resolves column names to indices, falling back to case-insensitive matching."""
        exact_index = {col: idx for idx, col in enumerate(table_columns)}
        lower_index = {col.lower(): idx for idx, col in enumerate(table_columns)}
        indices: list[int] = []
        for col in target_columns:
            idx = exact_index.get(col)
            if idx is None:
                idx = lower_index.get(col.lower())
            if idx is None:
                return None
            indices.append(idx)
        return indices

    def _keys_match(self, key_a: tuple[str, ...], key_b: tuple[str, ...]) -> bool:
        """Checks whether all values of key_a are in key_b or all values of key_b are in key_a."""
        if not key_a or not key_b:
            return key_a == key_b
        return self._is_sorted_subsequence(key_a, key_b) or self._is_sorted_subsequence(
            key_b, key_a
        )

    def _is_sorted_subsequence(
        self, small: tuple[str, ...], large: tuple[str, ...]
    ) -> bool:
        """Checks multiset inclusion (small <= large) for two sorted tuples."""
        if len(small) > len(large):
            return False
        i = 0
        n = len(small)
        for item in large:
            if i == n:
                return True
            if small[i] == item:
                i += 1
            elif small[i] < item:
                return False
        return i == n

    def _row_key(self, row: list[str]) -> tuple:
        """A hashable, order-independent representation of the values in a row"""
        return tuple(sorted(str(value) for value in row if self._consider_value(value)))
