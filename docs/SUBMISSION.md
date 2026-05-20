# Submission Guide

## Format

```
id,PitNextLap
439140,0.2
439141,0.3
439142,0.9
```

- One row per test ID
- `PitNextLap` must be a **probability** between 0 and 1
- Header required
- No extra columns

## Limits

| Limit | Value |
|---|---|
| Submissions per day | 5 |
| Final submissions (selected for judging) | 2 |
| Deadline | May 31, 2026 at 11:59 PM UTC |

## Generating a Submission

```python
import pandas as pd

sample = pd.read_csv('data/sample_submission.csv')
sample['PitNextLap'] = model_predictions   # your float probabilities

sample.to_csv('submissions/submission_v1.csv', index=False)
```

## Submitting via Kaggle CLI

```bash
kaggle competitions submit \
  -c playground-series-s6e5 \
  -f submissions/submission_v1.csv \
  -m "LightGBM baseline v1"
```

## Submission Log

Track submissions here to avoid wasting daily quota.

| Version | Date | CV AUC | Public LB | Notes |
|---|---|---|---|---|
| v1 | | | | Baseline LightGBM |
| v2 | | | | + feature engineering |

## Final Submission Selection

You must **select 2 final submissions** before the deadline.  
Strategy:
- Select your best public LB submission
- Select a more conservative / lower-variance submission as insurance
- Avoid selecting two highly correlated submissions

To select final submissions: go to **My Submissions** on the competition page and click **Use for Final Score**.
