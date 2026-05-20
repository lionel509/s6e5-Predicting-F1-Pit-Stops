# Dataset Description

## Source

Synthetically generated from the real-world **F1 Strategy Dataset**.  
Feature distributions are close to but not identical to the original.  
`Normalized_TyreLife` is intentionally removed (it made the target trivially predictable).

> You are allowed to use the original dataset as external data.

## Files

| File | Rows | Columns | Notes |
|---|---|---|---|
| `train.csv` | ~250k | 33 | Includes `PitNextLap` target |
| `test.csv` | ~188k | 32 | No target — generate probabilities |
| `sample_submission.csv` | ~188k | 2 | `id`, `PitNextLap` (all zeros) |

## Target

**`PitNextLap`** — binary (0 or 1)  
- `1` = the driver pits on the next lap  
- `0` = the driver does not pit  
- Highly imbalanced: most laps do not result in a pit stop

## ID Range

- Train IDs: start before 439,140  
- Test IDs: 439,140 → 627,304

## Features (33 total)

> Full column list will be populated after downloading the data. Run `scripts/describe_data.py` to auto-generate a schema.

### Likely Feature Categories (based on F1 strategy domain)

| Category | Examples |
|---|---|
| Lap info | `LapNumber`, `TotalLaps`, `LapsRemaining` |
| Tyre | `TyreAge`, `Compound`, `TyreLife` |
| Position | `Position`, `GridPosition` |
| Gaps | `GapToLeader`, `GapToCarAhead`, `GapToCarBehind` |
| Lap time | `LapTime`, `Sector1Time`, `Sector2Time`, `Sector3Time` |
| Race context | `RaceName`, `Year`, `DriverId`, `TeamId` |
| Weather | `TrackTemp`, `AirTemp`, `Humidity`, `Rainfall` |

## External Data

The original (non-synthetic) F1 strategy dataset is allowed under the competition rules.  
It may help as additional training signal, particularly for features the synthetic version distorts.

## License

[CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)
