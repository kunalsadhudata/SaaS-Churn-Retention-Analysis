# Data Cleaning Log

This document records every data-cleaning operation performed during the project.

| Step | Cleaning Rule | Rows Before | Rows After | Rows Affected | Status |
|---|---|---:|---:|---:|---|
| 1 | Initial dataset inspection | 7,043 | 7,043 | 0 rows removed | Completed |
| 2 | Convert TotalCharges to numeric | 7,043 | 7,043 | 11 blank values identified during numeric conversion | Completed |
| 3 | Handle blank TotalCharges for tenure 0 | 7,043 | 7,043 | 11 blank values replaced with 0 | Completed |
| 4 | Create numeric churn column | 7,043 | 7,043 | 7,043 values mapped (Yes = 1, No = 0) | Completed |
| 5 | Create tenure bands | 7,043 | 7,043 | 7,043 records categorized | Completed |
| 6 | Calculate services-per-customer | 7,043 | 7,043 | 7,043 records calculated | Completed |
| 7 | Load cleaned data into SQLite | 7,043 | 7,043 | 7,043 records loaded into customer_churn | Completed |

## Final Data Quality Verification

- Original dataset rows: 7,043
- Cleaned dataset rows: 7,043
- Original columns: 21
- Cleaned columns: 24
- Missing values after cleaning: 0
- Duplicate rows after cleaning: 0
- TotalCharges data type: float64
- Churn data type: int64
- SQLite table: customer_churn
- SQLite records verified: 7,043

## Churn Distribution

| Churn | Customer Count |
|---|---:|
| No (0) | 5,174 |
| Yes (1) | 1,869 |
| Total | 7,043 |

Note: No customer rows were removed during cleaning. The original raw dataset was preserved separately. All row counts and cleaning results were verified using Python and SQLite.
