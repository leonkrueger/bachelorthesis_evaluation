from enum import Enum


class Adjustments(Enum):
    DELETE_TABLE = 1
    DELETE_COLUMN = 2
    USE_SYNONYMS = 3
    USE_TABLE_SYNONYMS = 4
    USE_COLUMN_SYNONYMS = 5
    BATCH_INSERTS = 6
    SHUFFLE_COLUMNS = 7
    JOIN_INSERTS = 8
    REMOVE_JOIN_NAMES = 9


# Dictionary defines the different experiments
# Lists describe the adjustments made in each experiment
# Tuples define the adjustment and parameters
# If both synonyms should be used and tables deleted, it must happen in this order.
EXPERIMENTS = {
    # "table_deleted": {
    #     "adjustments": [(Adjustments.DELETE_TABLE, [0.0, 0.5, 1.0])],
    #     "y_label": "Ratio of removed table names",
    #     "strategies": [
    #         "Llama3_finetuned",
    #         "Llama3_not_finetuned",
    #         "Heuristic_exact",
    #         "Heuristic_fuzzy",
    #         "Heuristic_synonyms",
    #     ],
    # },
    # "columns_deleted": {
    #     "adjustments": [(Adjustments.DELETE_COLUMN, [0.0, 0.5, 1.0])],
    #     "y_label": "Ratio of removed column names",
    #     "strategies": [
    #         "Llama3_finetuned",
    #         "Llama3_not_finetuned",
    #     ],
    # },
    # "synonyms_used": {
    #     "adjustments": [(Adjustments.USE_SYNONYMS, [0.0, 0.5, 1.0])],
    #     "y_label": "Ratio of synonymous names used",
    #     "strategies": [
    #         "Llama3_finetuned",
    #         "Llama3_not_finetuned",
    #         "Heuristic_exact",
    #         "Heuristic_fuzzy",
    #         "Heuristic_synonyms",
    #     ],
    # },
    # "table_and_columns_deleted": {
    #     "adjustments": [
    #         (Adjustments.DELETE_TABLE, [0.5, 1.0]),
    #         (Adjustments.DELETE_COLUMN, [0.5, 1.0]),
    #     ],
    #     "y_label": "Tables and columns deleted",
    #     "strategies": [
    #         "Llama3_finetuned",
    #         "Llama3_not_finetuned",
    #         "GPT3_5",
    #         "GPT4o",
    #         "GPT4o_mini",
    #     ],
    # },
    # "existing_database_schema": {
    #     "adjustments": [
    #         (Adjustments.DELETE_TABLE, [0.0, 1.0]),
    #         (Adjustments.DELETE_COLUMN, [0.0, 1.0]),
    #     ],
    #     "predefined_database_schema": True,
    #     "strategies": [
    #         "Llama3_finetuned_dc",
    #         "Llama3_not_finetuned",
    #     ],
    # },
    # "paper_evaluation": {
    #     "adjustments": [
    #         (Adjustments.DELETE_COLUMN, [0.2]),
    #         (Adjustments.USE_COLUMN_SYNONYMS, [0.375]),
    #         (Adjustments.DELETE_TABLE, [0.5]),
    #         (Adjustments.USE_TABLE_SYNONYMS, [0.5]),
    #     ],
    #     "strategies": [
    #         "Llama3_not_finetuned",
    #         "Llama3_finetuned_dc",
    #         "Llama3_3_not_finetuned",
    #         "justine_v0",
    #         "justine_optimization_1",
    #         "justine_optimization_2",
    #         "justine_optimization_3",
    #         "justine_optimization_4",
    #     ],
    # },
    # "paper_evaluation_w_schema": {
    #     "adjustments": [
    #         (Adjustments.DELETE_COLUMN, [0.2]),
    #         (Adjustments.USE_COLUMN_SYNONYMS, [0.375]),
    #         (Adjustments.DELETE_TABLE, [0.5]),
    #         (Adjustments.USE_TABLE_SYNONYMS, [0.5]),
    #     ],
    #     "strategies": [
    #         "justine_v0",
    #         "justine_optimization_2",
    #     ],
    # },
    # "batch_insertion": {
    #     "adjustments": [
    #         (Adjustments.COMBINE_INSERTS, [0.8], (5, 10)),
    #         (Adjustments.DELETE_COLUMN, [0.2]),
    #         (Adjustments.USE_COLUMN_SYNONYMS, [0.375]),
    #         (Adjustments.DELETE_TABLE, [0.5]),
    #         (Adjustments.USE_TABLE_SYNONYMS, [0.5]),
    #     ],
    #     "strategies": [
    #         "justine_3_3_retry_with_feedback_two_shot",
    #     ],
    # },
    # "shuffled_columns": {
    #     "adjustments": [
    #         (Adjustments.SHUFFLE_COLUMNS, []),
    #         (Adjustments.DELETE_COLUMN, [0.2]),
    #         (Adjustments.USE_COLUMN_SYNONYMS, [0.375]),
    #         (Adjustments.DELETE_TABLE, [0.5]),
    #         (Adjustments.USE_TABLE_SYNONYMS, [0.5]),
    #     ],
    #     "strategies": [
    #         "justine_3_3_retry_with_feedback_two_shot",
    #     ],
    # },
    # "batch_shuffled_columns": {
    #     "adjustments": [
    #         (Adjustments.SHUFFLE_COLUMNS, []),
    #         (Adjustments.BATCH_INSERTS, [0.8], (5, 10)),
    #         (Adjustments.DELETE_COLUMN, [0.2]),
    #         (Adjustments.USE_COLUMN_SYNONYMS, [0.375]),
    #         (Adjustments.DELETE_TABLE, [0.5]),
    #         (Adjustments.USE_TABLE_SYNONYMS, [0.5]),
    #     ],
    #     "strategies": ["justine_3_3_retry_with_feedback_two_shot", "gpt-6-luna"],
    # },
    # "thesis_base_evaluation": {
    #     "adjustments": [
    #         (Adjustments.SHUFFLE_COLUMNS, []),
    #         (Adjustments.BATCH_INSERTS, [0.5], (5, 10)),
    #         (Adjustments.DELETE_COLUMN, [0.3]),
    #         (Adjustments.USE_COLUMN_SYNONYMS, [0.5]),
    #         (Adjustments.DELETE_TABLE, [0.5]),
    #         (Adjustments.USE_TABLE_SYNONYMS, [0.6]),
    #     ],
    #     "strategies": [
    #         "justine_3_3_retry_with_feedback_two_shot",
    #     ],
    # },
    "normalization_evaluation": {
        "adjustments": [
            (Adjustments.JOIN_INSERTS, 2, (2, 3)),
            (Adjustments.BATCH_INSERTS, [0.5], (5, 10)),
            (Adjustments.SHUFFLE_COLUMNS, []),
            (Adjustments.DELETE_COLUMN, [0.3]),
            (Adjustments.USE_COLUMN_SYNONYMS, [0.5]),
            (Adjustments.DELETE_TABLE, [0.5]),
            (Adjustments.USE_TABLE_SYNONYMS, [0.6]),
            (Adjustments.REMOVE_JOIN_NAMES,)
        ],
        "strategies": [
            "justine_3_3_normalization_on_insertion",
        ],
    }
}

FINE_TUNING = {
    "missing_tables": [
        (Adjustments.DELETE_TABLE, 0.5),
        (Adjustments.DELETE_COLUMN, 0.5),
    ],
    "missing_columns": [(Adjustments.DELETE_COLUMN, 0.5)],
}
