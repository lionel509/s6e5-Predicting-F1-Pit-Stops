# Exploratory Data Analysis Notes

> Populate this file as you explore `notebooks/01_eda.ipynb`.

## Class Balance

- Target `PitNextLap` is heavily imbalanced (most rows are 0)
- Pit stops typically happen ~1-2 times per race per driver
- Expect roughly 3–7% positive rate depending on race length

## Key Distributions to Check

- [ ] Tyre age distribution — expect strong signal near pit windows
- [ ] Lap number vs pit probability — pit stops cluster at predictable lap ranges
- [ ] Compound type — softer compounds pit more frequently
- [ ] Gap to car ahead/behind — undercuts trigger pits
- [ ] Safety car / virtual safety car laps — opportunistic stops

## Correlations to Investigate

- Tyre age × Compound interaction
- Position × Gap × LapsRemaining (strategic undercut windows)
- Sector time degradation (tyre wear proxy)

## Train vs Test Distribution

- Check for distribution shift between train and test
- Synthetic data may introduce artifacts not present in real F1 data
- Compare against original F1 strategy dataset if available

## Missing Values

- [ ] Count NaN per column
- [ ] Check if missingness is systematic (e.g., first lap of race, safety car laps)

## Findings

| Finding | Impact | Action |
|---|---|---|
| _(fill in after EDA)_ | | |
