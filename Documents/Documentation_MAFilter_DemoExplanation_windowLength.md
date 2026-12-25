# Demo: how long should a moving average window be?

*DRAFT, not yet seen by Sean. Script `DemoScripts/script_demo_MAFilter_windowLength.m`; it shows `fcn_AVAR_mseMA`. Menu option 1 of `script_demo_MAFilter`.*

## How to run it

After `script_demo_MAFilter` has run once (it sets the path), type:
```
script_demo_MAFilter_windowLength
```
To open it at the growing window, panel 4:
```
demoStartPanel = 4; script_demo_MAFilter_windowLength
```

## Panel by panel

| Panel | What it shows | What to notice |
|---|---|---|
| 1 of 6 | The goal: the window length with the smallest error | An empty plot of signal against time |
| 2 of 6 | The setup: a true signal that wanders at random | It has no steady value to average toward |
| 3 of 6 | The measurements: the true signal plus white noise | The noise has a standard deviation of 0.14 |
| 4 of 6 (11 steps) | The filter's output, with the window M doubling from 1 to 1024 samples | The output gets smoother, then starts to lag. The RMS error falls from 0.141 to 0.023 at M = 64, and is back up to 0.057 at M = 1024 |
| 5 of 6 | The mean squared error against M, measured and calculated | A short window lets noise through; a long one lags |
| 6 of 6 | The summary | M = 64 is the best of the windows tried, in the run and in the formula |

## The idea

The error has two parts. The noise that gets through shrinks as the window grows. The lag behind the wandering signal grows with it. Their sum has a lowest point:

```
calculatedMSE = fcn_AVAR_mseMA(powerSpectralDensity, randomWalkCoefficient, windowLength, samplingInterval, 1);
```

## The last panel

![The last panel of the demo: mean squared error against window length, measured and calculated, both lowest at 64 samples](../Images/DemoExplanation_windowLength_lastPanel.png)

## Try this

- Make `randomWalkCoefficient` ten times larger: the signal wanders more, and the best window gets shorter.
- Make `powerSpectralDensity` ten times larger: there is more noise, and the best window gets longer.

## Where it is tested

`Functions/script_test_fcn_AVAR_mseMA.m`.
