# MAFilter: which script makes each figure

## Review now
Every plotted figure in `Images/` has a script that makes it. For 12 of the 13, today's scripts give the same data to rounding error. Three figures look different from what the scripts draw today (section 2); they are kept as the record of the January 2024 results (D004). Nothing is waiting for review.

## 1. The figures
Each name stands for an `.eps` file and its matching `.fig` file. All scripts are in `Functions/`.

| Figure in `Images/` | Script | Figure number | Matches today's script? |
|---|---|---|---|
| `ma_InOutDemo` | `script_AVAR_demonstrateAVAROfMA` | 12345 | No, see 2.1 |
| `ma_type1InOutAVAR` | `script_AVAR_demonstrateAVAROfMA` | 12346 | Yes |
| `ma_type1CompareOutAVAR` | `script_AVAR_demonstrateAVAROfMA` | 12347 | Data yes, legend no, see 2.2 |
| `ma_avarEulerArea` | `script_AVAR_demonstrateAreaOfAVAR` | 1 | Yes |
| `ma_avarTrapezoidalArea` | `script_AVAR_demonstrateAreaOfAVAR` | 2 | Yes |
| `ma_effectOfNoiseRatio` | `script_AVAR_effectOfNoiseRatio` | 1 | Yes |
| `ma_testSignal` | `script_AVAR_effectOfNoiseRatio` | 2 | Yes |
| `ma_avarTestSignal` | `script_AVAR_effectOfNoiseRatio` | 3 | Data yes, legend no, see 2.2 |
| `ma_effectOfSamplingFrequency` | `script_AVAR_effectOfSamplingFrequency` | 1 | Yes |
| `ma_type1avarOfError` | `script_AVAR_analyzeRWinMAfilter` | 1 | Yes |
| `ma_type1AreaOfAVARvsMSE` | `script_AVAR_analyzeRWinMAfilter` | 2 | Yes |
| `ma_type1AreaOfAVARplusSignal` | `script_AVAR_analyzeRWinMAfilter` | 3 | Yes |
| `ma_type1MSEestVScalc` | `script_AVAR_mseRWinMAfilter` | 1 | Yes |
| `ma_SystemRep` (`.eps` and `.svg`) | none: a drawing of the block diagram | | |

## 2. Figures that look different today
The scripts were changed on 2026-12-14 (commit 22bb762); the stored figures are from January 2024.

- **2.1 `ma_InOutDemo`:** it is the same signal, but the script now adds 5 to it and also shows the first three outputs, before the window is full ("Trimmed Output").
- **2.2 `ma_type1CompareOutAVAR` and `ma_avarTestSignal`:** same data. "Estimated" in the legend is now "Sampled data", and in the first one "Calculated" is now "Properties".

## 3. Script figures that are not stored
- `script_AVAR_analyzeCONSTANTinMAfilter`, figures 1 to 5: nothing for the constant input case is stored.
- `script_AVAR_analyzeRWinMAfilter`, figure 4 (under-filtering and over-filtering), and figures 11 and 13, which are figures 1 and 3 in a one-column layout for the American Control Conference.

## 4. How this was checked
On 2026-12-25 all seven analysis scripts were run in a hidden MATLAB R2025b, and all finished without errors. The plotted lines of each stored `.fig` file were compared with those of every script figure. The scripts fix the random seed, so a rerun gives the same noise. "Yes" means every line agrees within 1e-6 (the largest difference found was 7e-16) and the titles, axis labels and legends are the same. Long lines were compared at about 1000 to 2000 points each.

- Scripts that draw the same data twice were told apart by layout: the `.eps` files are wide, as figures 1 and 3 are, not tall, as 11 and 13 are.
- `ma_avarEulerArea` and `ma_avarTrapezoidalArea` hold the same lines; the first has 16 shaded blocks and the second has one shaded area.
- Not compared: colors, line styles and axis limits. The `.eps` files were not compared with their `.fig` files, except for size.

## Open questions
None.

## Change log
- 2026-12-25 First version (W010).
- 2026-12-25 Q008: three stored figures no longer look like what the scripts draw. (A) Keep them, as the record of the January 2024 results. (B) Redraw the three with today's scripts. Sean's answer: A (D004).
