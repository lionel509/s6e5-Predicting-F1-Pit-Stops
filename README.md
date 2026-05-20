# Predicting F1 Pit Stops — Kaggle Playground S6E5

Predict whether a Formula 1 driver will pit on the **next lap**.  
Evaluation metric: **AUC-ROC**  
Deadline: **May 31, 2026**

---

## Quick Start

```bash
# 1. Install dependencies
pip install -r requirements.txt

# 2. Download competition data (requires Kaggle credentials — see docs/SETUP.md)
bash scripts/download_data.sh

# 3. Explore the data
jupyter notebook notebooks/01_eda.ipynb
```

---

## Project Structure

```
.
├── data/                  # Raw and processed datasets (gitignored)
│   ├── train.csv
│   ├── test.csv
│   └── sample_submission.csv
├── docs/                  # Competition notes and strategy
│   ├── SETUP.md           # Kaggle credentials + environment setup
│   ├── DATA.md            # Dataset description and column reference
│   ├── FEATURES.md        # Feature engineering ideas and decisions
│   ├── APPROACH.md        # Modeling strategy
│   ├── EDA.md             # Key EDA findings
│   └── SUBMISSION.md      # Submission format and leaderboard notes
├── notebooks/             # Jupyter notebooks (numbered in run order)
│   ├── 01_eda.ipynb
│   ├── 02_feature_engineering.ipynb
│   └── 03_modeling.ipynb
├── scripts/               # Utility scripts
│   └── download_data.sh   # Kaggle data download
├── requirements.txt
└── README.md
```

---

## Competition Links

- [Competition page](https://www.kaggle.com/competitions/playground-series-s6e5)
- [Dataset description](https://www.kaggle.com/competitions/playground-series-s6e5/data)
- [Leaderboard](https://www.kaggle.com/competitions/playground-series-s6e5/leaderboard)

---

## Key Facts

| Item | Detail |
|---|---|
| Host | Kaggle / Google LLC |
| Series | Playground Series Season 6, Episode 5 |
| Task | Binary classification |
| Metric | AUC-ROC |
| Max submissions/day | 5 |
| Max final submissions | 2 |
| Max team size | 3 |
| Prize | Kaggle merchandise (top 3) |
| License | CC BY 4.0 |
