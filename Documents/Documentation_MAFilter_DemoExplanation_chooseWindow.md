# Demo: choose the window from the area under an AVAR curve

*DRAFT, not yet seen by Sean. Script `DemoScripts/script_demo_MAFilter_chooseWindow.m`; it shows `fcn_AVAR_favar` and `fcn_AVAR_mseMA`. Menu option 3 of `script_demo_MAFilter`. It is a short version of the study in `Functions/script_AVAR_analyzeRWinMAfilter.m`.*

## How to run it

After `script_demo_MAFilter` has run once (it sets the path), type:
```
script_demo_MAFilter_chooseWindow
```
To open it at the area plot, panel 4:
```
demoStartPanel = 4; script_demo_MAFilter_chooseWindow
```

## Panel by panel

| Panel | What it shows | What to notice |
|---|---|---|
| 1 of 6 | The goal: choose a window length from one run | Both axes are logarithmic |
| 2 of 6 | The setup: the Allan variance (AVAR) of the error with no filtering | The error is then white noise only, so the curve falls |
| 3 of 6 (13 steps) | The curve for each window, M doubling from 1 to 4096 samples | The left side sinks as M grows, and the right side rises |
| 4 of 6 | The area under each curve, against M | It has a lowest point |
| 5 of 6 | The mean squared error (MSE) from the formula, on the same axes | It turns at about the same place |
| 6 of 6 | The summary | Both are lowest at M = 64, of the windows tried |

## The idea

The error of a good filter is small at every averaging length, so the area under its AVAR curve is small too. The area is the sum of trapezoids, one for each doubling of the interval:

```
errorAVAR  = fcn_AVAR_favar([filterError; 0], listOfIntervals);
areaOfAVAR = sum(0.5*(errorAVAR(1:end-1) + errorAVAR(2:end)));
```

Two limits of this demo. The filter's error is known here because the true signal was synthesized. And M = 64 and M = 128 give nearly the same area (0.00093 and 0.00097), so another run may choose 128.

## The last panel

![The last panel of the demo: the area under the AVAR curve and the mean squared error against window length, both lowest at 64 samples](../Images/DemoExplanation_chooseWindow_lastPanel.png)

## Try this

- Change the 1 in `rng(1,'twister')` to other numbers: see how often the area still chooses 64.
- Make `randomWalkCoefficient` ten times larger: both curves move their lowest point to a shorter window.

## Where it is tested

`Functions/script_test_fcn_AVAR_mseMA.m`. The area itself has no function, so no test.
