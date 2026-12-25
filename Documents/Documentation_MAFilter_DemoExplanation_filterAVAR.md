# Demo: what a moving average does to Allan variance

*DRAFT, not yet seen by Sean. Script `DemoScripts/script_demo_MAFilter_filterAVAR.m`; it shows `fcn_AVAR_avarMA` and `fcn_AVAR_favar`. Menu option 2 of `script_demo_MAFilter`.*

## How to run it

After `script_demo_MAFilter` has run once (it sets the path), type:
```
script_demo_MAFilter_filterAVAR
```
To open it at the first filtered curve, panel 3:
```
demoStartPanel = 3; script_demo_MAFilter_filterAVAR
```

## Panel by panel

| Panel | What it shows | What to notice |
|---|---|---|
| 1 of 6 | The goal: which averaging lengths does the filter change? | Both axes are logarithmic |
| 2 of 6 | The setup: the Allan variance (AVAR) of the input, white noise plus a random walk | White noise makes the left side fall, the random walk makes the right side rise |
| 3 of 6 | The filter's output with a window of 4 samples | Only the left end drops |
| 4 of 6 | The output with a window of 64 samples | Much more of the left side drops |
| 5 of 6 | The same curves calculated from the noise parameters (dashed) | They agree well, except at the longest intervals |
| 6 of 6 | The summary | The filter lowers AVAR at intervals shorter than its window, and hardly beyond |

## The idea

AVAR compares neighboring averages of the signal. A moving average has already averaged over its window, so averages shorter than the window change little from one to the next. Averages much longer than the window hardly notice the filter.

```
estimatedAVAR  = fcn_AVAR_favar([outputSignal; 0], listOfIntervals);
calculatedAVAR = fcn_AVAR_avarMA(powerSpectralDensity, randomWalkCoefficient, listOfIntervals, windowLength, samplingInterval, 0);
```

At the longest interval the estimates are up to 1.7 times the calculated values in this run, since few long averages fit in one signal.

## The last panel

![The last panel of the demo: Allan variance of the input and of the filter's output for windows of 4 and 64 samples, with the calculated curves dashed](../Images/DemoExplanation_filterAVAR_lastPanel.png)

## Try this

- Change `listOfWindows` to `[1; 16; 1024]`: the drop reaches further to the right.
- Change the 1 in `rng(1,'twister')` to another number: the right end of the estimates moves, and the left end hardly does.

## Where it is tested

`Functions/script_test_fcn_AVAR_avarMA.m`.
