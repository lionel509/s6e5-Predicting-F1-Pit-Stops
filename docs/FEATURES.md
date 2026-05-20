# Feature Engineering

## Strategy

F1 pit stops are driven by tyre degradation, race strategy, and track position.  
The most predictive features will encode **how close a driver is to a strategic pit window**.

---

## Tyre Features

| Feature | Description | Priority |
|---|---|---|
| `TyreAge` | Laps on current set of tyres | High |
| `Compound` | Tyre compound (soft/medium/hard/inter/wet) | High |
| `TyreAge × Compound` | Interaction — soft degrades faster | High |
| `ExpectedStintLength` | Average stint length per compound per track | Medium |
| `TyreAgeRatio` | `TyreAge / ExpectedStintLength` | Medium |
| `LapsUntilExpectedPit` | `ExpectedStintLength - TyreAge` | Medium |

## Lap / Race Progress Features

| Feature | Description | Priority |
|---|---|---|
| `LapsRemaining` | `TotalLaps - LapNumber` | High |
| `RaceProgress` | `LapNumber / TotalLaps` | High |
| `LapsRemainingTyreAge` | `LapsRemaining / TyreAge` | Medium |
| `InPitWindow` | Binary flag — within typical pit lap range | Medium |

## Gap / Position Features

| Feature | Description | Priority |
|---|---|---|
| `UndercutThreat` | `GapToCarBehind < 1.5s` — being undercut | High |
| `UndercutOpportunity` | `GapToCarAhead < 2.5s` — can undercut leader | High |
| `PositionChange` | Delta position from previous lap | Medium |

## Lap Time / Pace Features

| Feature | Description | Priority |
|---|---|---|
| `LapTimeDelta` | `LapTime - PersonalBestLap` | High |
| `SectorDegradation` | Rolling avg of sector time increases | Medium |
| `PaceLoss` | Lap time vs expected pace for compound | Medium |

## Rolling / Lag Features

| Feature | Description | Priority |
|---|---|---|
| `LapTimeLag1` | Lap time 1 lap ago | Medium |
| `LapTimeRolling3` | 3-lap rolling avg lap time | Medium |
| `TyreAgeSinceLastPit` | Laps since last pit (= TyreAge) | Low |

## Categorical Encodings

| Feature | Method |
|---|---|
| `Compound` | Ordinal (soft=0, medium=1, hard=2, inter=3, wet=4) |
| `RaceName` | Target encode (mean pit rate per track) |
| `DriverId` | Target encode (mean pit rate per driver style) |
| `TeamId` | Target encode (mean pit rate per team strategy) |

---

## Features to Avoid

- `Normalized_TyreLife` — removed by organizers (would trivially solve the task)
- Future-leaking features — don't use anything that reveals the next lap's outcome
- High-cardinality raw strings without encoding

---

## Validation Notes

- Use group-based CV: split by race (not random rows) to avoid leakage
- Each race is a time series — shuffle-splitting rows within a race leaks future lap data
