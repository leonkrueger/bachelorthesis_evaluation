"""
Creates the data used for the generation of synonyms.
``table_or_column`` attribute specified if the synonyms should be created for the tables or columns and can be either "table" or "column".
"""

import json
import os
import traceback
from collections import defaultdict
from random import Random

from util.insert_parser import parse_insert
from util.processing_utils import get_data_from_create_table, insert_to_string

folder = "test_data"
table_or_column = "column"

random = Random()


def get_data_for_one_database(
    database_file_path: str, database_name: str
) -> list[dict[str, str]]:
    data = []

    try:
        inserts = defaultdict(lambda: [])
        database_state = {}

        with open(database_file_path, encoding="utf-8") as inserts_file:
            inserts_file_content = inserts_file.read()

            table_name = ""
            columns = []

            # Preprocess all
            for insert in inserts_file_content.split(";\n"):
                insert = insert.strip()

                if insert.startswith("CREATE TABLE"):
                    _, table_name, _, column_data, _ = get_data_from_create_table(
                        insert, use_mysql_quotes=False
                    )
                    columns = [column[0] for column in column_data]
                    database_state[table_name] = columns

                if insert.startswith("INSERT"):
                    inserts[insert.split()[2]].append(insert)

        for table_name, table_inserts in inserts.items():
            # Sample data point from all inserts
            table_inserts = [insert for insert in table_inserts if len(insert) < 2000]
            inserts = random.choices(table_inserts, k=min(5, len(table_inserts)))
            inserts_as_str = []
            for insert in inserts:
                parsed_insert = parse_insert(insert)
                parsed_insert["table"] = table_name
                parsed_insert["columns"] = database_state[table_name]
                # Every insert statement contains only one row
                parsed_insert["values"] = parsed_insert["values"][0]

                inserts_as_str.append(insert_to_string(parsed_insert))

            data.append(
                {
                    "query": inserts_as_str,
                    "database_name": database_name,
                    "table_name": table_name,
                }
                if table_or_column == "table"
                else {
                    "query": inserts_as_str,
                    "database_name": database_name,
                    "table_name": table_name,
                    "column_names": database_state[table_name],
                }
            )

        print(f"\033[92mProcessed database {database_file_path}\033[0m")
    except Exception as e:
        print(traceback.format_exc())
        print(f"\033[91mERROR in database {database_file_path}\033[0m")

    return data


if __name__ == "__main__":
    if table_or_column != "table" and table_or_column != "column":
        raise AttributeError()

    data = []
    for db in os.listdir(folder):
        db_path = os.path.join(folder, db, "gold_standard_input.sql")
        if not os.path.isfile(db_path):
            continue

        data.extend(get_data_for_one_database(db_path, "_".join(db.split("_")[1:])))

    with open(
        os.path.join(folder, f"{table_or_column}_synonym_generation_data.json"),
        mode="w",
        encoding="utf-8",
    ) as data_file:
        json.dump(data, data_file)
