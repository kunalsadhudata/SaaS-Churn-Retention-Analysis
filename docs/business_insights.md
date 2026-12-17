
# SaaS Churn & Retention Analysis — Business Insights

## 1. Business Objective

The objective of this analysis is to identify customer segments with higher churn risk, understand the revenue exposure associated with churned customers, and recommend where a limited customer retention budget should be prioritized.

**Primary business question:**

Which subscribers are most likely to churn, and how should a limited retention budget be spent to recover the most revenue?

**Stakeholder:** Head of Customer Success.

## 2. Dataset Overview

This project uses the IBM Telco Customer Churn dataset, originally containing telecommunications customer records.

The dataset is used as a subscription-business case study. It represents telecom customers and services; it is not data from an actual SaaS company.

| Metric | Result |
|---|---:|
| Total customers | 7,043 |
| Churned customers | 1,869 |
| Retained customers | 5,174 |
| Overall churn rate | 26.54% |
| Retention rate | 73.46% |

The analysis uses customer demographics, tenure, contract type, internet service, payment method, service adoption, and billing information.

## 3. Key Churn Findings

### 3.1 Contract Type

| Contract | Customers | Churned | Churn Rate |
|---|---:|---:|---:|
| Month-to-month | 3,875 | 1,655 | 42.71% |
| One year | 1,473 | 166 | 11.27% |
| Two year | 1,695 | 48 | 2.83% |

**Business insight:**

Month-to-month customers have substantially higher churn than customers on longer contracts. This segment also represents the largest number of churned customers.

The business should prioritize understanding why month-to-month customers leave and test suitable retention incentives before renewal or cancellation.

### 3.2 Payment Method

| Payment Method | Customers | Churned | Churn Rate |
|---|---:|---:|---:|
| Electronic check | 2,365 | 1,071 | 45.29% |
| Mailed check | 1,612 | 308 | 19.11% |
| Bank transfer (automatic) | 1,544 | 258 | 16.71% |
| Credit card (automatic) | 1,522 | 232 | 15.24% |

**Business insight:**

Electronic-check customers have the highest churn rate and account for the largest number of churned customers among payment methods.

The business should investigate payment experience, billing friction, and customer preferences. An experiment encouraging convenient automatic payment methods may be worth testing.

These results show an association, not proof that payment method causes churn.

### 3.3 Internet Service

| Internet Service | Customers | Churned | Churn Rate |
|---|---:|---:|---:|
| Fiber optic | 3,096 | 1,297 | 41.89% |
| DSL | 2,421 | 459 | 18.96% |
| No internet | 1,526 | 113 | 7.40% |

**Business insight:**

Fiber-optic customers have a considerably higher churn rate and represent the largest churned customer group by internet service.

The business should investigate service quality, customer support, pricing, and expectations among fiber-optic subscribers.

### 3.4 Customer Tenure

| Tenure Band | Customers | Churned | Churn Rate |
|---|---:|---:|---:|
| 0–12 months | 2,186 | 1,037 | 47.44% |
| 13–24 months | 1,024 | 294 | 28.71% |
| 25–48 months | 1,594 | 325 | 20.39% |
| 49+ months | 2,239 | 213 | 9.51% |

**Business insight:**

Customers in their first 12 months have the highest churn rate. Churn decreases as tenure increases.

This highlights the importance of early customer onboarding, first-year engagement, and proactive support.

### 3.5 Senior Citizen Segment

| Segment | Customers | Churned | Churn Rate |
|---|---:|---:|---:|
| Senior citizens | 1,142 | 476 | 41.68% |
| Non-senior citizens | 5,901 | 1,393 | 23.61% |

**Business insight:**

The senior citizen segment has a higher observed churn rate. The business should investigate whether support accessibility, service expectations, or plan suitability differ for this group.

This is a segment-level observation, not a causal explanation.

### 3.6 Monthly Charge Bands

The analysis uses these thresholds:
- Low Charges: below $35
- Medium Charges: $35 to below $70
- High Charges: $70 or above

| Monthly Charge Band | Customers | Churned | Churn Rate |
|---|---:|---:|---:|
| High Charges | 3,591 | 1,274 | 35.48% |
| Medium Charges | 1,721 | 407 | 23.65% |
| Low Charges | 1,731 | 188 | 10.86% |

**Business insight:**

Customers with higher monthly charges show a higher churn rate. The business should investigate perceived value, pricing concerns, and service satisfaction among high-charge customers.

High monthly charges alone do not prove that a customer will churn.

### 3.7 Service Adoption

The analysis also examined churn across the engineered ServiceCount field.

| Service Count | Customers | Churned | Churn Rate |
|---|---:|---:|---:|
| 0 | 80 | 35 | 43.75% |
| 1 | 1,701 | 359 | 21.11% |
| 2 | 1,188 | 390 | 32.83% |
| 3 | 965 | 352 | 36.48% |
| 4 | 922 | 289 | 31.34% |
| 5 | 908 | 232 | 25.55% |
| 6 | 676 | 152 | 22.49% |
| 7 | 395 | 49 | 12.41% |
| 8 | 208 | 11 | 5.29% |

**Business insight:**

Higher service adoption is generally associated with lower churn, although the relationship is not perfectly consistent.

The zero-service group has a high churn rate but contains only 80 customers, so its result should be interpreted cautiously.

The business could test whether suitable additional services and better product education improve customer engagement and retention.

## 4. Revenue Exposure Analysis

Revenue exposure is measured using the monthly charges associated with customers recorded as churned.

It represents the monthly charge value associated with former customers in this dataset. It is not current revenue, a forecast, or a guaranteed recoverable amount.

### 4.1 Revenue by Churn Status

| Churn Status | Customers | Combined Monthly Charges | Average Monthly Charge | Historical Total Charges |
|---|---:|---:|---:|---:|
| Retained | 5,174 | $316,985.75 | $61.27 | $13,193,241.80 |
| Churned | 1,869 | $139,130.85 | $74.44 | $2,862,926.90 |

**Business insight:**

Churned customers had a higher average monthly charge than retained customers.

Their combined monthly charges were $139,130.85 in the dataset. This indicates meaningful historical recurring-charge exposure associated with churn.

It should not be interpreted as revenue that can automatically be recovered through retention campaigns.

### 4.2 Revenue Exposure by Contract

| Contract | Churned Customers | Monthly Charge Exposure |
|---|---:|---:|
| Month-to-month | 1,655 | $120,847.10 |
| One year | 166 | $14,118.45 |
| Two year | 48 | $4,165.30 |

Month-to-month customers account for approximately **86.85%** of the total monthly charge exposure associated with churned customers.

**Business insight:**

Month-to-month customers should be a major retention priority because this group combines a high churn rate, a large churned customer count, and the largest monthly charge exposure.

### 4.3 Revenue Exposure by Payment Method

| Payment Method | Churned Customers | Monthly Charge Exposure |
|---|---:|---:|
| Electronic check | 1,071 | $84,288.75 |
| Bank transfer (automatic) | 258 | $20,091.90 |
| Credit card (automatic) | 232 | $17,946.60 |
| Mailed check | 308 | $16,803.60 |

Electronic-check customers account for approximately **60.59%** of the total monthly charge exposure associated with churned customers.

**Business insight:**

Electronic-check customers represent an important retention segment because they combine the highest payment-method churn rate with the largest associated monthly charge exposure.

### 4.4 Revenue Exposure by Internet Service

| Internet Service | Churned Customers | Monthly Charge Exposure |
|---|---:|---:|
| Fiber optic | 1,297 | $114,300.05 |
| DSL | 459 | $22,529.20 |
| No internet | 113 | $2,301.60 |

Fiber-optic customers account for approximately **82.15%** of the total monthly charge exposure associated with churned customers.

**Business insight:**

Fiber-optic customers should receive attention in retention analysis because they represent both a high-churn segment and the largest internet-service-related monthly charge exposure.

## 5. High-Charge Customer Analysis

The overall average monthly charge is **$64.76**.

Customers with monthly charges above this average were analyzed separately.

| Metric | Result |
|---|---:|
| Above-average-charge customers | 3,923 |
| Churned customers | 1,355 |
| Retained customers | 2,568 |
| Churn rate | 34.54% |

### Contract Analysis Within Above-Average-Charge Customers

| Contract | Customers | Churned | Retained | Churn Rate |
|---|---:|---:|---:|---:|
| Month-to-month | 2,300 | 1,187 | 1,113 | 51.61% |
| One year | 785 | 130 | 655 | 16.56% |
| Two year | 838 | 38 | 800 | 4.53% |

**Business insight:**

Above-average-charge month-to-month customers show a churn rate of 51.61%.

This is a strong priority segment for further investigation because it combines higher charges with a flexible contract structure.

However, the available analysis does not establish the exact intersection of this segment with fiber-optic or electronic-check customers. Those combined segments require a separate cross-tabulation before their customer counts or revenue exposure can be claimed.

## 6. Recommended Retention Priorities

| Priority | Segment or opportunity | Recommended action |
|---|---|---|
| 1 | Above-average-charge, month-to-month customers | Proactive retention outreach, value review, and carefully tested contract incentives |
| 2 | First-year customers | Improve onboarding, early engagement, and proactive support |
| 3 | Electronic-check customers | Investigate billing friction and test convenient automatic payment options |
| 4 | Fiber-optic customers | Investigate service quality, support issues, pricing, and customer expectations |
| 5 | Senior citizen customers | Review support accessibility and plan suitability |
| 6 | Customers with low service adoption | Test relevant service education and onboarding recommendations |

### Retention Budget Recommendation

A limited retention budget should not be distributed equally across every customer segment.

The business should prioritize customers using three dimensions:

1. **Churn risk:** How likely is the customer segment to churn?
2. **Revenue exposure:** What monthly charge value is associated with the segment?
3. **Retention feasibility:** Can an intervention realistically retain the customer at an acceptable cost?

The first group to investigate should be above-average-charge month-to-month customers. Early-tenure customers, electronic-check customers, and fiber-optic customers should also be included in targeted retention experiments.

Do not offer discounts to every at-risk customer. Test specific interventions, measure their impact, and compare the value retained against the campaign cost.

The dataset does not include intervention costs, profit margins, or experimental retention outcomes. Therefore, an exact optimal budget allocation or recovered-revenue estimate cannot yet be calculated.

## 7. Important Business Limitations

- The dataset is historical telecom customer data used as a subscription-business case study.
- Observed relationships do not establish causation.
- Monthly charge exposure is not guaranteed recoverable revenue.
- Segment comparisons do not automatically establish combined-segment counts.
- The dataset does not provide campaign costs, intervention effectiveness, or customer-level profit margins.
- Further predictive modeling and controlled retention experiments are needed before making individual customer-level decisions.

## 8. SQL Skills Demonstrated

The SQL analysis used:

- SELECT and column selection
- WHERE filtering
- DISTINCT
- ORDER BY and LIMIT
- GROUP BY
- COUNT, SUM, AVG and ROUND
- CASE WHEN
- HAVING
- Conditional aggregation
- Subqueries
- Common Table Expressions (CTEs)

The final SQL library contains 22 statements across two files. All 22 statements were successfully executed against the SQLite database.

## 9. Python and SQL Validation

The core churn metrics were independently calculated using Python and SQL.

| Metric | Python | SQL |
|---|---:|---:|
| Total customers | 7,043 | 7,043 |
| Churned customers | 1,869 | 1,869 |
| Retained customers | 5,174 | 5,174 |
| Churn rate | 26.54% | 26.54% |

The matching results confirm consistency between the Python and SQL calculations for these core metrics.

## 10. Final Business Conclusion

The analysis identifies several customer segments with elevated churn:

- Month-to-month customers: 42.71% churn rate.
- Electronic-check customers: 45.29%.
- Fiber-optic customers: 41.89%.
- Customers with 0–12 months of tenure: 47.44%.
- Senior citizens: 41.68%.
- High monthly-charge customers: 35.48%.

The strongest combined finding from the above-average-charge analysis is that month-to-month customers in this group have a 51.61% churn rate.

Month-to-month customers also account for approximately 86.85% of churned-customer monthly charge exposure, while fiber-optic and electronic-check customers account for approximately 82.15% and 60.59% of that exposure within their respective categories.

**The recommended business direction is to prioritize high-risk customers with meaningful monthly charge exposure, strengthen first-year customer engagement, investigate billing and service experience, and validate retention interventions through controlled experiments.**

The objective is not simply to reduce churn. It is to retain valuable customers efficiently while ensuring that retention spending produces measurable business value.
