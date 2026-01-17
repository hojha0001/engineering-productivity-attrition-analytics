# Modeling Approach

This project uses a supervised learning approach to predict
employee attrition risk.

## Data Sources
- Employee demographic attributes
- Engineering productivity metrics
- Engagement and performance signals

## Feature Engineering
- Rolling 3-month averages of productivity metrics
- Engagement score trends
- Code review turnaround patterns

## Models Used
- Logistic Regression (baseline)
- Gradient Boosting Classifier (final model)

## Evaluation Metrics
- ROC-AUC
- Precision at high-risk thresholds

The final model is selected based on predictive performance
and interpretability for business stakeholders.
