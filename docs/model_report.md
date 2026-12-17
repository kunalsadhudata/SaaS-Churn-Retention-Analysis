# Machine Learning & Churn Prediction — Model Report

## 1. Project Context

This project uses the IBM Telco Customer Churn dataset as a subscription-business case study. The dataset represents telecom subscribers, not customers of an actual SaaS company.

The objective is to identify subscribers with elevated churn risk and understand how predictions could support targeted retention activities.

**Business question:** Which subscribers are most likely to churn, and how should a limited retention budget be spent to recover the most revenue?

## 2. Prediction Objective

Build a baseline classification model to predict whether a subscriber will churn.

- Target variable: `Churn`
- `0`: Retained
- `1`: Churned
- Model: Logistic Regression

The model predicts churn classification and probability. It does not directly calculate the financial value of a retention intervention.

## 3. Dataset and Feature Selection

- Total records: 7,043
- Total original columns: 24
- Selected input features: 18
- Numerical features: 3
- Categorical features: 15
- Target: `Churn`

Excluded columns:

| Column | Reason |
|---|---|
| `customerID` | Identifier, not a meaningful predictive feature |
| `Churn` | Target variable |
| `Churn_Original` | Duplicate representation of the target |
| `TotalCharges` | Accumulated charges closely related to tenure; conservatively excluded |
| `TenureBand` | Derived from tenure |
| `ServiceCount` | Derived feature excluded from this baseline |

## 4. Data Preparation and Methodology

The dataset was divided into training and testing sets:

- Training set: 5,634 records (80%)
- Testing set: 1,409 records (20%)
- Random state: 42
- Stratification: Applied using the target variable

A preprocessing pipeline was used:

- `StandardScaler` for numerical features.
- `OneHotEncoder(drop="first", handle_unknown="ignore")` for categorical features.
- `ColumnTransformer` to apply the appropriate transformations.
- `Pipeline` to combine preprocessing and model training.

The preprocessing steps were fitted on training data to avoid learning transformation parameters from the test set.

## 5. Model Performance

The baseline Logistic Regression model achieved the following test-set results:

| Evaluation Metric | Result |
|---|---:|
| Accuracy | 79.70% |
| Precision (Churn) | 63.75% |
| Recall (Churn) | 54.55% |
| F1-score (Churn) | 58.79% |
| ROC-AUC | 0.8393 |

### Interpretation

- Accuracy of 79.70% indicates the proportion of correctly classified test records.
- Churn precision of 63.75% means that approximately 64% of subscribers predicted to churn actually churned.
- Churn recall of 54.55% means that the model identified approximately 55% of actual churners.
- ROC-AUC of 0.8393 indicates good ability to distinguish between churned and retained subscribers across classification thresholds.

Accuracy alone is not sufficient for evaluating this model because missing an actual churner can have business consequences.

## 6. Confusion Matrix

The final confusion matrix:

| | Predicted Retained | Predicted Churned |
|---|---:|---:|
| Actual Retained | 919 | 116 |
| Actual Churned | 170 | 204 |

- True Negatives: 919
- False Positives: 116
- False Negatives: 170
- True Positives: 204

### Business Interpretation

The model correctly identified 204 churned subscribers but missed 170 actual churners.

False negatives are important because these subscribers may not be selected for retention campaigns despite eventually churning.

False positives represent retained subscribers incorrectly flagged as churn risks. Contacting them may consume retention resources unnecessarily.

The business should consider both types of errors when selecting a classification threshold.

## 7. ROC Curve

The final ROC-AUC score is **0.8393**.

The ROC curve remains above the random-classifier diagonal, indicating that the model has useful discriminatory ability.

However, the final classification threshold should be selected based on business costs and benefits, not accuracy alone. Threshold selection should use validation data rather than repeatedly tuning against the test set.

## 8. Feature Coefficient Interpretation

Logistic Regression coefficients were converted into odds ratios using the exponential function.

Some notable associations:

| Feature | Odds Ratio | Interpretation |
|---|---:|---|
| Fiber optic internet | 3.41 | Higher churn odds compared with the reference internet-service category |
| Two-year contract | 0.27 | Lower churn odds compared with the reference contract category |
| One-year contract | 0.50 | Lower churn odds compared with the reference contract category |
| Electronic check | 1.47 | Higher churn odds compared with the reference payment category |
| Streaming Movies | 1.50 | Higher churn odds compared with the reference category |
| Online Security | 0.72 | Lower churn odds compared with the reference category |

For numerical features, coefficients are based on standardized inputs. Therefore, their odds ratios represent a one-standard-deviation increase.

These are model-based associations, not proof of causation. They also depend on the other features included in the model.

## 9. Data Leakage Audit

The feature-selection audit confirmed:

- The target variable was excluded from the input features.
- Customer identifiers were excluded.
- Duplicate target representation was excluded.
- Derived tenure and service-count features were excluded.
- Preprocessing was fitted within the training pipeline.

Feature availability at the intended prediction time must still be checked before any real-world deployment.

## 10. Model Limitations and Risks

1. **Dataset context:** The data is telecom customer data used as a subscription-business case study, not actual SaaS company data.
2. **Class imbalance:** The dataset contains approximately 73.46% retained subscribers and 26.54% churned subscribers.
3. **Missed churners:** The model's churn recall is 54.55%, so it misses a substantial proportion of actual churners.
4. **Single train/test split:** Performance may vary across different samples. Cross-validation would provide stronger validation.
5. **Prediction timing:** The dataset does not establish a prospective prediction date. Features must be available before the churn outcome occurs.
6. **Model assumptions:** Logistic Regression models linear relationships in log-odds and may not capture complex patterns.
7. **Correlated features:** Relationships between features can influence coefficient interpretation.
8. **Business limitations:** The model does not estimate intervention cost, expected retained revenue, or the probability that a retention offer changes customer behaviour.

## 11. Business Recommendations

Based on the model and earlier exploratory and SQL analysis:

- Prioritize investigation of short-tenure subscribers.
- Review month-to-month contract subscribers for retention opportunities.
- Examine churn patterns among fiber-optic subscribers.
- Investigate the high churn observed among electronic-check payment users.
- Evaluate targeted retention campaigns and measure their actual outcomes.

These segments are candidates for investigation, not guaranteed successful intervention targets.

A retention-budget decision should consider:

- Predicted churn risk.
- Expected revenue or customer value.
- Retention offer cost.
- Probability that the intervention changes customer behaviour.
- Expected financial value of retaining the subscriber.

## 12. Conclusion

The baseline Logistic Regression model provides a useful starting point for identifying subscribers with elevated churn risk.

It achieved 79.70% accuracy and a ROC-AUC of 0.8393 on the test set. However, its 54.55% churn recall shows that many actual churners remain unidentified.

Further validation, threshold optimization, and campaign-level financial analysis are required before operational deployment.

The model should support business decision-making rather than replace it.