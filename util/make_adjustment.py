import copy
import os
from random import Random
from typing import Any
from collections import defaultdict, Counter

from util.adjustments import Adjustments

random = Random()


def make_adjustment(
    adjustment: tuple[Any],
    combinations: dict[str, list[dict[str, Any]]],
    table_synonyms: dict[str, list[str]],
    column_synonyms: dict[str, dict[str, list[str]]],
    foreign_keys: list[dict[str, str | list[str]]],
    used_joins: list[list[str]] | None,
) -> dict[str, list[dict[str, Any]]]:
    match adjustment[0]:
        case Adjustments.DELETE_TABLE:
            return delete_attribute(adjustment[1:], combinations, "table")
        case Adjustments.DELETE_COLUMN:
            return delete_attribute(adjustment[1:], combinations, "columns")
        case Adjustments.USE_SYNONYMS:
            return use_synonyms(
                adjustment[1:], combinations, table_synonyms, column_synonyms
            )
        case Adjustments.USE_TABLE_SYNONYMS:
            return use_table_synonyms(adjustment[1:], combinations, table_synonyms)
        case Adjustments.USE_COLUMN_SYNONYMS:
            return use_column_synonyms(adjustment[1:], combinations, column_synonyms)
        case Adjustments.BATCH_INSERTS:
            return batch_inserts(adjustment[1:], combinations)
        case Adjustments.SHUFFLE_COLUMNS:
            return shuffle_columns(combinations)
        case Adjustments.JOIN_INSERTS:
            return join_inserts(adjustment[1:], combinations, foreign_keys, used_joins)
        case _:
            return combinations


def delete_attribute(
    params: tuple[Any], combinations: dict[str, list[dict[str, Any]]], attribute: str
) -> dict[str, list[dict[str, Any]]]:
    new_combinations = {}
    for delete_ratio in params[0]:
        for name, inserts in combinations.items():
            modified_inserts = []
            for insert in inserts:
                modified_insert = copy.deepcopy(insert)
                if random.random() < delete_ratio:
                    del modified_insert[attribute]
                modified_inserts.append(modified_insert)
            new_combinations[name + "_" + str(delete_ratio)] = modified_inserts
    return new_combinations


def use_synonyms(
    params: tuple[Any],
    combinations: dict[str, list[dict[str, Any]]],
    table_synonyms: dict[str, list[str]],
    column_synonyms: dict[str, dict[str, list[str]]],
) -> dict[str, list[dict[str, Any]]]:
    new_combinations = {}
    for synonym_ratio in params[0]:
        for name, inserts in combinations.items():
            modified_inserts = []
            for insert in inserts:
                modified_insert = copy.deepcopy(insert)

                # Use synonym for table if table was not deleted and insert is randomly selected
                if "table" in insert and random.random() < synonym_ratio:
                    modified_insert["table"] = (
                        random.choice(table_synonyms[insert["table"]])
                        if insert["table"] in table_synonyms
                        and len(table_synonyms[insert["table"]]) > 0
                        else insert["table"]
                    )

                # Use synonyms for columns if columns were not deleted and column is randomly selected
                if "columns" in insert:
                    for column_index in range(len(insert["columns"])):
                        if random.random() < synonym_ratio:
                            possible_synonyms = (
                                [
                                    synonym
                                    for synonym in column_synonyms[insert["table"]][
                                        insert["columns"][column_index]
                                    ]
                                    if synonym not in modified_insert["columns"]
                                ]
                                if insert["table"] in column_synonyms
                                and insert["columns"][column_index]
                                in column_synonyms[insert["table"]]
                                else []
                            )

                            if len(possible_synonyms) == 0 and insert["columns"][
                                column_index
                            ] in [
                                column
                                for index, column in enumerate(
                                    modified_insert["columns"]
                                )
                                if index != column_index
                            ]:
                                print(
                                    f"Error when generating synonym for {insert['columns'][column_index]}"
                                )

                            modified_insert["columns"][column_index] = (
                                random.choice(possible_synonyms)
                                if len(possible_synonyms) > 0
                                else insert["columns"][column_index]
                            )

                modified_inserts.append(modified_insert)
            new_combinations[name + "_" + str(synonym_ratio)] = modified_inserts
    return new_combinations


def use_table_synonyms(
    params: tuple[Any],
    combinations: dict[str, list[dict[str, Any]]],
    table_synonyms: dict[str, list[str]],
) -> dict[str, list[dict[str, Any]]]:
    new_combinations = {}
    for synonym_ratio in params[0]:
        for name, inserts in combinations.items():
            modified_inserts = []
            for insert in inserts:
                modified_insert = copy.deepcopy(insert)

                # Use synonym for table if table was not deleted and insert is randomly selected
                if "table" in insert and random.random() < synonym_ratio:
                    modified_insert["table"] = (
                        random.choice(table_synonyms[insert["table"]])
                        if insert["table"] in table_synonyms
                        and len(table_synonyms[insert["table"]]) > 0
                        else insert["table"]
                    )
                modified_inserts.append(modified_insert)
            new_combinations[name + "_" + str(synonym_ratio)] = modified_inserts
    return new_combinations


def use_column_synonyms(
    params: tuple[Any],
    combinations: dict[str, list[dict[str, Any]]],
    column_synonyms: dict[str, dict[str, list[str]]],
) -> dict[str, list[dict[str, Any]]]:
    new_combinations = {}
    for synonym_ratio in params[0]:
        for name, inserts in combinations.items():
            modified_inserts = []
            for insert in inserts:
                modified_insert = copy.deepcopy(insert)

                # Use synonyms for columns if columns were not deleted and column is randomly selected
                if "columns" in insert:
                    for column_index in range(len(insert["columns"])):
                        if random.random() < synonym_ratio:
                            possible_synonyms = (
                                [
                                    synonym
                                    for synonym in column_synonyms[insert["table"]][
                                        insert["columns"][column_index]
                                    ]
                                    if synonym not in modified_insert["columns"]
                                ]
                                if insert["table"] in column_synonyms
                                and insert["columns"][column_index]
                                in column_synonyms[insert["table"]]
                                else []
                            )

                            if len(possible_synonyms) == 0 and insert["columns"][
                                column_index
                            ] in [
                                column
                                for index, column in enumerate(
                                    modified_insert["columns"]
                                )
                                if index != column_index
                            ]:
                                print(
                                    f"Error when generating synonym for {insert['columns'][column_index]}"
                                )

                            modified_insert["columns"][column_index] = (
                                random.choice(possible_synonyms)
                                if len(possible_synonyms) > 0
                                else insert["columns"][column_index]
                            )

                modified_inserts.append(modified_insert)
            new_combinations[name + "_" + str(synonym_ratio)] = modified_inserts
    return new_combinations


def batch_inserts(
    params: tuple[Any],
    combinations: dict[str, list[dict[str, Any]]],
) -> dict[str, list[dict[str, Any]]]:
    """
    Requires table and column names to be present!

    Parameter description:
    - 0: List of ratios of inserts to combine
    - 1: (min, max) range of number of inserts to combine in each insert
    """
    new_combinations = {}
    for combination_ratio in params[0]:
        for name, inserts in combinations.items():
            modified_inserts = []
            inserts_to_combine = defaultdict(lambda: [])

            for insert in inserts:
                modified_insert = copy.deepcopy(insert)
                modified_insert["values"] = [modified_insert["values"]]

                if random.random() < combination_ratio:
                    # Combine as insert
                    inserts_to_combine[insert["table"]].append(modified_insert)
                else:
                    # Use as single insert
                    modified_inserts.append(modified_insert)

            for table_name, table_inserts in inserts_to_combine.items():
                random.shuffle(table_inserts)

                while len(table_inserts) != 0:
                    insert_len = random.randint(params[1][0], params[1][1])
                    if insert_len > len(table_inserts):
                        insert_len = len(table_inserts)

                    combined_inserts = [table_inserts.pop() for _ in range(insert_len)]

                    universal_columns = []
                    seen_columns = set()

                    for insert in combined_inserts:
                        for col in insert["columns"]:
                            if col not in seen_columns:
                                universal_columns.append(col)
                                seen_columns.add(col)

                    combined_values = []

                    for insert in combined_inserts:
                        col_index_map = {
                            col: i for i, col in enumerate(insert["columns"])
                        }

                        aligned_row = []
                        for col in universal_columns:
                            if col in col_index_map:
                                aligned_row.append(
                                    insert["values"][0][col_index_map[col]]
                                )
                            else:
                                aligned_row.append(None)

                        combined_values.append(tuple(aligned_row))

                    combined_insert = {
                        "table": table_name,
                        "columns": universal_columns,
                        "values": combined_values,
                    }
                    modified_inserts.append(combined_insert)

        random.shuffle(modified_inserts)
        new_combinations[name + "_" + str(combination_ratio)] = modified_inserts

    return new_combinations


def shuffle_columns(
    combinations: dict[str, list[dict[str, Any]]],
) -> dict[str, list[dict[str, Any]]]:
    new_combinations = {}
    for name, inserts in combinations.items():
        modified_inserts = []
        for insert in inserts:
            modified_insert = copy.deepcopy(insert)

            is_multirow_insert = isinstance(modified_insert["values"][0], (list, tuple))
            indices = list(
                range(
                    len(modified_insert["values"][0])
                    if is_multirow_insert
                    else len(modified_insert["values"])
                )
            )
            random.shuffle(indices)

            shuffled_values = (
                [[] for _ in range(len(modified_inserts["values"]))]
                if is_multirow_insert
                else []
            )
            shuffled_columns = []
            for i in indices:
                if is_multirow_insert:
                    for j in range(len(modified_insert["values"])):
                        shuffled_values[j].append(modified_insert["values"][j][i])
                else:
                    shuffled_values.append(modified_insert["values"][i])

                if "columns" in modified_insert:
                    shuffled_columns.append(modified_insert["columns"][i])

            modified_insert["values"] = shuffled_values
            if "columns" in modified_insert:
                modified_insert["columns"] = shuffled_columns

            modified_inserts.append(modified_insert)
        new_combinations[name] = modified_inserts
    return new_combinations


def join_inserts(
    params: tuple[Any],
    combinations: dict[str, list[dict[str, Any]]],
    foreign_keys: list[dict[str, str | list[str]]],
    _: list[list[str]] | None,
) -> dict[str, list[dict[str, Any]]]:
    """
    Needs to be the first adjustment applied, as it requires table and column names to be present and no batched insersts!

    Tables are always joined entirely. It is not possible to join only some of the inserts of a table.

    Parameter description:
    - 0: Number of joined tables to create
    - 1: number of tables to join for each joined table
    """
    column_synonyms = {}

    def modified_column_name(table_name: str, column_name: str) -> str:
        name = f"{table_name}___{column_name}"
        if name in column_synonyms:
            return column_synonyms[name]
        return name

    def update_column_synonyms(old_name: str, new_name: str) -> None:
        column_synonyms[old_name] = new_name
        for synoynm in column_synonyms.items():
            if synoynm[1] == old_name:
                column_synonyms[synoynm[0]] = new_name

    joins_to_perform = []
    used_tables = set()
    for _ in range(params[0]):  # TODO: use used_joins
        # Do not join tables from different joined tables
        usable_foreign_keys = [
            fk
            for fk in foreign_keys
            if fk["table_name"] not in used_tables
            and fk["reference_table_name"] not in used_tables
        ]
        if len(usable_foreign_keys) == 0:
            break

        joined_tables = set()
        fk = random.choice(usable_foreign_keys)
        joins_to_perform.append(fk)
        joined_tables.add(fk["table_name"])
        joined_tables.add(fk["reference_table_name"])
        while len(joined_tables) < params[1]:
            possible_joins = [
                fk
                for fk in usable_foreign_keys
                if fk["table_name"] in joined_tables
                and fk["reference_table_name"] not in joined_tables
                or fk["reference_table_name"] in joined_tables
                and fk["table_name"] not in joined_tables
            ]
            if len(possible_joins) == 0:
                break
            fk = random.choice(possible_joins)
            joins_to_perform.append(fk)
            joined_tables.add(fk["table_name"])
            joined_tables.add(fk["reference_table_name"])
        used_tables.update(joined_tables)

    new_combinations = {}
    for name, inserts in combinations.items():
        table_to_idx = {}
        idx_to_inserts = defaultdict(lambda: [])

        max_idx = 0
        for insert in inserts:
            modified_insert = copy.deepcopy(insert)

            # Use modified column names to avoid duplicates
            for column_index in range(len(modified_insert["columns"])):
                modified_insert["columns"][column_index] = modified_column_name(
                    modified_insert["table"], modified_insert["columns"][column_index]
                )

            table_idx = table_to_idx.get(insert["table"], max_idx)
            if table_idx == max_idx:
                max_idx += 1
                table_to_idx[insert["table"]] = table_idx
            idx_to_inserts[table_idx].append(modified_insert)

        for fk in joins_to_perform:
            table_idx = table_to_idx[fk["table_name"]]
            ref_table_idx = table_to_idx[fk["reference_table_name"]]

            # Hash the reference table inserts by the reference column values
            hashed_reference_table = defaultdict(lambda: [])
            for insert in idx_to_inserts[ref_table_idx]:
                ref_key_idx = insert["columns"].index(
                    modified_column_name(
                        fk["reference_table_name"],
                        fk["reference_column_names"][0].lower(),
                    )
                )
                hashed_reference_table[insert["values"][ref_key_idx]].append(insert)

            # Join the inserts
            joined_inserts = []
            for insert in idx_to_inserts[table_idx]:
                key_idx = insert["columns"].index(
                    modified_column_name(
                        fk["table_name"], fk["column_names"][0].lower()
                    )
                )
                key = insert["values"][key_idx]

                if key not in hashed_reference_table:
                    # TODO: Use NULL values instead
                    continue

                for ref_insert in hashed_reference_table[key]:
                    joined_insert = copy.deepcopy(ref_insert)

                    ref_key_idx = joined_insert["columns"].index(
                        modified_column_name(
                            fk["reference_table_name"],
                            fk["reference_column_names"][0].lower(),
                        )
                    )
                    joined_insert["table"] = insert["table"]
                    joined_insert["columns"].extend(insert["columns"][:key_idx])
                    joined_insert["columns"].extend(insert["columns"][key_idx + 1 :])
                    joined_insert["column_types"].extend(
                        insert["column_types"][:key_idx]
                    )
                    joined_insert["column_types"].extend(
                        insert["column_types"][key_idx + 1 :]
                    )
                    joined_insert["values"].extend(insert["values"][:key_idx])
                    joined_insert["values"].extend(insert["values"][key_idx + 1 :])
                    joined_inserts.append(joined_insert)
            idx_to_inserts[table_idx] = joined_inserts
            del idx_to_inserts[ref_table_idx]
            table_to_idx[fk["reference_table_name"]] = table_idx
            update_column_synonyms(
                modified_column_name(fk["table_name"], fk["column_names"][0].lower()),
                modified_column_name(
                    fk["reference_table_name"],
                    fk["reference_column_names"][0].lower(),
                ),
            )

        modified_inserts = []
        for inserts in idx_to_inserts.values():
            # Undo modified column names for all unqiue column names
            for insert in inserts:
                counter = Counter([c.split("___")[1] for c in insert["columns"]])
                for i, col in enumerate(insert["columns"]):
                    if counter[col.split("___")[1]] == 1:
                        insert["columns"][i] = col.split("___")[1]
                    else:
                        insert["columns"][i] = col.replace("___", "_")

            modified_inserts.extend(inserts)
        new_combinations[name] = modified_inserts

    return new_combinations
