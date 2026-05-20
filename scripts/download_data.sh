#!/usr/bin/env bash
# Download competition data for playground-series-s6e5
# Requires kaggle CLI and ~/.kaggle/kaggle.json — see docs/SETUP.md

set -e

COMP="playground-series-s6e5"
DATA_DIR="$(dirname "$0")/../data"

echo "Downloading $COMP data into $DATA_DIR ..."
mkdir -p "$DATA_DIR"

kaggle competitions download -c "$COMP" -p "$DATA_DIR"

echo "Unzipping ..."
unzip -o "$DATA_DIR/${COMP}.zip" -d "$DATA_DIR"
rm "$DATA_DIR/${COMP}.zip"

echo "Done. Files in $DATA_DIR:"
ls -lh "$DATA_DIR"
