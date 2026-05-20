# Setup Guide

## Environment

```bash
pip install -r requirements.txt
```

## Kaggle API Credentials

1. Log in to [kaggle.com](https://www.kaggle.com)
2. Go to **Account → API → Create New Token**
3. This downloads `kaggle.json`
4. Place it at `~/.kaggle/kaggle.json`
5. Set permissions: `chmod 600 ~/.kaggle/kaggle.json`

On Windows (WSL), you can also place it at:
```
C:\Users\<you>\.kaggle\kaggle.json
```

## Download Data

```bash
bash scripts/download_data.sh
```

This downloads `train.csv`, `test.csv`, and `sample_submission.csv` into `data/`.

## Verify Setup

```bash
kaggle competitions list | grep playground-series-s6e5
```
