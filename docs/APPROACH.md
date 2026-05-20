# Modeling Approach

## Objective

Binary classification: predict probability that `PitNextLap == 1`.  
Scored by **AUC-ROC** — calibration matters less than ranking, but balanced probability outputs help ensembles.

---

## Baseline

Start with a simple LightGBM on raw features to establish a baseline score before engineering.

```python
import lightgbm as lgb
from sklearn.model_selection import StratifiedGroupKFold

model = lgb.LGBMClassifier(
    n_estimators=1000,
    learning_rate=0.05,
    num_leaves=63,
    class_weight='balanced',
    random_state=42,
)
```

---

## Cross-Validation Strategy

**Critical:** Do NOT use random row-level splits. Each race is a time series.  
Leaking future laps of the same race inflates CV score but hurts public LB.

```
StratifiedGroupKFold(n_splits=5)
groups = df['RaceId']   # or (Year, RaceName) composite
```

---

## Model Stack

### Tier 1 — Tree-Based (primary)

| Model | Notes |
|---|---|
| LightGBM | Fast, strong baseline, handles categoricals |
| XGBoost | Often complementary to LGBM |
| CatBoost | Good on categoricals without manual encoding |

### Tier 2 — Linear / Distance

| Model | Notes |
|---|---|
| Logistic Regression | Good as blend anchor — well-calibrated |
| Ridge | Smooth probability signal |

### Tier 3 — Neural

| Model | Notes |
|---|---|
| TabNet / FT-Transformer | May capture interaction effects |
| MLP | Lightweight option for blending |

---

## Ensembling

1. **Average OOF probabilities** across folds for each model
2. **Blend** model outputs with optimized weights (use `scipy.optimize`)
3. **Rank averaging** — convert each model's predictions to ranks before averaging reduces outlier sensitivity

```python
# Rank averaging
from scipy.stats import rankdata
blend = sum(rankdata(pred) / len(pred) for pred in preds) / len(preds)
```

---

## Hyperparameter Tuning

Use **Optuna** for efficient Bayesian search on the best single model before blending.

```bash
pip install optuna
```

Key params for LightGBM:
- `num_leaves`: 31–255
- `min_child_samples`: 10–100
- `feature_fraction`: 0.5–1.0
- `bagging_fraction`: 0.5–1.0
- `lambda_l1`, `lambda_l2`: regularization

---

## Handling Class Imbalance

- Use `class_weight='balanced'` or `scale_pos_weight` (XGBoost)
- Optionally oversample minority class with SMOTE on training fold only
- Do NOT resample validation folds — AUC is threshold-free so imbalance matters less

---

## Experiment Tracking

Log each run to `experiments/` with:
- CV AUC score
- Feature set used
- Model config
- Public LB score after submission
