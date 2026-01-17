# Engineering Productivity & Attrition Analytics

This project demonstrates an end-to-end People Analytics workflow
focused on identifying early signals of declining engineering productivity
and predicting attrition risk.

The goal is to enable proactive interventions by Engineering Managers
and People Partners before unexpected attrition occurs.

---

## Problem Statement

Unexpected engineer attrition leads to:
- Delivery delays
- Increased hiring and onboarding costs
- Loss of critical team knowledge

This project uses engineering activity and people signals to
build predictive features and train a model that flags attrition risk
early and consistently.

---

## Data Overview

The project uses synthetic but realistic datasets representing:

- **Engineering activity**
  - Commits
  - Pull requests merged
  - Deployment frequency
  - Code review turnaround time

- **People signals**
  - Engagement scores
  - Performance ratings
  - Attrition labels

Data is organized into:
Data/
├── Raw/
└── processed/


---

## Feature Engineering

Key features are generated using rolling 3-month windows to capture trends:

- Average commits (3 months)
- Average PRs merged (3 months)
- Average code review turnaround time (3 months)
- Average engagement score (3 months)

These features help capture early behavioral changes rather than
single-month noise.

---

## Modeling Approach

- **Model**: Gradient Boosting Classifier
- **Target**: Attrition flag
- **Train/Test Split**: 80/20 with stratification
- **Evaluation Metric**: ROC-AUC

The model balances predictive performance with interpretability
for non-technical stakeholders.

---

## Results

- The trained model produces a valid ROC-AUC score on the test set
- Attrition risk scores can be used to segment engineers into
  low, medium, and high-risk groups

The output is a serialized model artifact:


models/attrition_model.pkl 


---

## Business Impact

Reducing unexpected engineer attrition by even 5% can significantly
lower hiring and onboarding costs while improving delivery predictability.

This project enables:
- Earlier manager check-ins
- Better workforce planning
- Fewer surprise attrition events

---

## Repository Structure

├── notebooks/
│ ├── 01_eda_engineering_productivity.ipynb
│ ├── 02_feature_engineering.ipynb
│ ├── 03_model_training_validation.ipynb
│ └── 04_llm_text_analysis.ipynb
├── Data/
│ ├── Raw/
│ └── processed/
├── models/
├── sql/
├── src/
├── dashboards/
└── docs/



---

## How to Run

1. Generate or place raw data in `Data/Raw`
2. Run notebooks in order:
   - `01_eda_engineering_productivity.ipynb`
   - `02_feature_engineering.ipynb`
   - `03_model_training_validation.ipynb`
3. Trained model will be saved in `models/`

---

## Notes

- The focus of this project is analytical thinking and workflow design,
  not UI or dashboard tooling
- Model artifacts are generated programmatically for reproducibility
