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

## 4. Known Limitations

- Observational data does not establish causation.
- Retention offers require A/B testing to measure actual effectiveness.
- Dataset characteristics and row counts must be verified after download.

## 5. Decision Log

No analytical decisions beyond the initial business framing have been made yet.
