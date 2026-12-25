# MAFilter: what was done unattended on 2026-12-25

## Review now
For Sean, about 15 minutes in all:
1. **Watch the three draft demos** (section 1). Run `script_demo_MAFilter` and press Enter in the menu for each.
2. **Merge the branch** `claude/2026-12-24-figure-sources`. The merge message is in the chat.

No question is open.

## 1. The demos (drafts)
Each takes under a minute. Its last panel is shown here; the link explains every panel.

### 1.1 How long should a moving average window be?
A short window lets noise through, and a long one lags behind the signal. Of the windows tried, 64 samples has the smallest error, in the run and in the formula. [Explanation](Documentation_MAFilter_DemoExplanation_windowLength.md)

![Mean squared error against window length, measured and calculated, both lowest at 64 samples](../Images/DemoExplanation_windowLength_lastPanel.png)

### 1.2 What does a moving average do to Allan variance?
It lowers it at intervals shorter than the window, and hardly beyond. The calculated curves (dashed) agree with the estimates, except at the longest intervals. [Explanation](Documentation_MAFilter_DemoExplanation_filterAVAR.md)

![Allan variance of the input and of the filter's output for windows of 4 and 64 samples, with the calculated curves dashed](../Images/DemoExplanation_filterAVAR_lastPanel.png)

### 1.3 Can the area under an AVAR curve choose the window?
In this run, yes: the area and the mean squared error are both lowest at 64 samples. The area at 128 samples is only 5% higher, so another run may choose 128. [Explanation](Documentation_MAFilter_DemoExplanation_chooseWindow.md)

![The area under the AVAR curve and the mean squared error against window length, both lowest at 64 samples](../Images/DemoExplanation_chooseWindow_lastPanel.png)

## 2. The template
The repo follows IVSG template v1.10. `script_demo_MAFilter` in the root sets the path, installs the libraries and opens the menu of demos. The template's setup block and installer are exact copies. The study's scripts were not rewritten.

## 3. The shared functions
Eight shared functions now come from AllanVarianceClassLibrary, release AVAR_2026_12_25. The old copies are in `Archive/`, off the path; nothing was deleted.

| Check | Result |
|---|---|
| Six shared functions, same inputs, old copy against library | Exactly the same, except the flicker noise value at an interval of 1 sample, which the library has corrected |
| Six analysis scripts, 20 figures, before and after | Every plotted line and every label exactly the same |
| Stored figures in `Images/` | None changed. The comparison in [figureSources](Documentation_MAFilter_figureSources.md) still holds |

The library's input checker accepts a type name it does not know, without a word. Because of that, `fcn_AVAR_RDeltaWhiteNoise` and `fcn_AVAR_RDeltaRandomWalk` would no longer have caught a wrong lag. Both now check it themselves, and the library was told (REQ_MAFilter_W013).

## 4. Not checked
- How the demos look and feel on the screen: they were run hidden.
- `fcn_AVAR_plotCompareAvar` and `fcn_AVAR_checkInputsToFunctions` were compared by reading their code, not by results.
- `script_AVAR_mseRWinMAfilter` was not run again with the library: the functions it uses have not changed, apart from the input checker.
- The library's flicker noise correction was not compared with a published source. No script here uses flicker noise.

## Change log
- 2026-12-25 First version (W009, W011, W012).
