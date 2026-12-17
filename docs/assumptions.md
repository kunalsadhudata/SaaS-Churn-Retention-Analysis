# Project Assumptions and Decisions

## 1. Business Context

The project uses the IBM Telco Customer Churn dataset.

Although the original dataset represents a telecommunications business, we interpret it through a subscription-business perspective.

Terminology:
- Customers are referred to as subscribers.
- Service offerings are discussed as subscription services or plans.
- Churn represents subscription cancellation.

## 2. Business Scenario

The stakeholder is the Head of Customer Success.

The stakeholder has a limited retention budget and wants to identify subscribers at risk of leaving.

## 3. Analytical Assumptions

| ID | Assumption | Status |
|---|---|---|
| A01 | Telecom subscription behaviour is used as a proxy for a subscription business. | Accepted |
| A02 | Retention save rate will be an assumed input, not an observed result. | Pending |
| A03 | Months retained after an offer will be an assumed input. | Pending |
| A04 | Retention offer cost will be an assumed input. | Pending |
| A05 | Blank TotalCharges values are replaced with 0 only for customers with tenure = 0, after verifying that all 11 blank values belong to these customers. | Accepted |
| A06 | Churn is converted into a numeric target: Yes = 1 and No = 0. Original labels are preserved in Churn_Original. | Accepted |
| A07 | Tenure is grouped into four bands: 0–12, 13–24, 25–48, and 49+ months. | Accepted |
| A08 | ServiceCount counts only exact "Yes" values across the eight selected service columns. Values such as "No internet service" are not counted. | Accepted |
| A09 | No customer rows are removed during data cleaning. | Accepted |

## 4. Known Limitations

- Observational data does not establish causation.
- Retention offers require A/B testing to measure actual effectiveness.
- The dataset represents telecommunications customers, not a general SaaS company.
- The dataset contains 7,043 customer records and 21 original columns.
- Retention campaign effectiveness and actual offer costs are not provided by the original dataset.

## 5. Decision Log

| Decision | Description | Status |
|---|---|---|
| D01 | Use the IBM Telco Customer Churn dataset as a subscription-business case study. | Completed |
| D02 | Preserve the original raw dataset and perform cleaning on a separate working copy. | Completed |
| D03 | Handle the 11 blank TotalCharges values using the verified zero-tenure rule. | Completed |
| D04 | Create numeric churn, tenure bands, and ServiceCount features. | Completed |
| D05 | Save the cleaned dataset as CSV and load it into SQLite. | Completed |

## 6. Data Preparation Results

- Original dataset: 7,043 rows and 21 columns.
- Cleaned dataset: 7,043 rows and 24 columns.
- Missing values after cleaning: 0.
- Duplicate rows after cleaning: 0.
- Customers who churned: 1,869.
- Customers who did not churn: 5,174.
- SQLite table: customer_churn.
- SQLite records independently verified: 7,043.
