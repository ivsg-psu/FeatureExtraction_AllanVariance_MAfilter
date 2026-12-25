
# FeatureExtraction_AllanVariance_MAfilter

<p align="center">
  <img src="./Images/ma_SystemRep.svg" alt="Block diagram: a reference input plus noise enters the moving average filter, and the filter's output is compared with the reference input to give the error" width="720">
</p>

This repo studies the moving average (MA) filter with Allan variance (AVAR). It asks how long the filter's window should be when a signal contains both white noise and random walk, and compares two ways to judge that: the mean squared error (MSE) of the filter, and the area under the AVAR curve of the filter's error.

***

## Table of Contents

1. [About the Project](#about-the-project)
2. [Getting Started](#getting-started)
3. [Repo Structure](#repo-structure)
4. [Functions](#functions)
5. [Usage](#usage)
6. [License](#license)
7. [Major release versions](#major-release-versions)
8. [Contact](#contact)

***

## About The Project

A moving average filter replaces each sample with the average of the last M samples, where M is the window length. A short window lets white noise through (under-filtering). A long window reacts slowly to real changes in the signal (over-filtering). The best window lies between the two.

The MSE measures this directly, but it needs the true signal and many repeated runs. The scripts here plot the MSE next to the area under the AVAR curve of the filter's error, taken from a single run, so that the two can be compared across window lengths.

Two cases are studied:

1. **Random walk input** corrupted by white noise
2. **Constant input** corrupted by random walk and white noise

* Inputs:
  * the power spectral density of the white noise [unit^2 s]
  * the random walk coefficient [unit/sqrt(s)]
  * the window length M [samples] and the sampling interval [s]
* Outputs:
  * the calculated MSE and AVAR of the filter [unit^2]
  * plots that compare calculated values with values estimated from synthesized signals

All signals are synthesized, so no data files are needed.

[Back to top](#featureextraction_allanvariance_mafilter)

***

## Getting Started

### Installation

1. Install MATLAB with the Statistics and Machine Learning Toolbox, which is needed for `normrnd` and `icdf`. The moving average functions and the constant input analysis were last run in R2025b.

2. Clone the repo

   ```sh
   git clone https://github.com/ivsg-psu/FeatureExtraction_AllanVariance_MAfilter
   ```

3. In MATLAB, make the `Functions` folder the current folder. Nothing else needs to be installed.

4. Confirm it works by running the constant input analysis:

   ```Matlab
   script_AVAR_analyzeCONSTANTinMAfilter
   ```

   It should finish without errors and open five figures.

**Note:** every analysis script starts with `clear all` and `close all`, so save your work in MATLAB first.

[Back to top](#featureextraction_allanvariance_mafilter)

***

## Repo Structure

### Directories

* `/Functions`: all functions, their test scripts, and the analysis scripts
* `/Images`: the figures, as `.eps` files with the matching MATLAB `.fig` files
* `/Data`: empty except for a template readme, since all signals are synthesized
* `/Documents`: working records of the repo

### Dependencies

None beyond the toolbox above. The general `fcn_AVAR_` functions are copies of shared Allan variance functions whose home is the AllanVarianceClassLibrary repo. Fixes to them are made there first.

[Back to top](#featureextraction_allanvariance_mafilter)

***

## Functions

### Core functions

* **fcn_AVAR_avarMA** calculates the AVAR of a moving average filter from the noise parameters. The noise model input selects the AVAR of the filter's output (0), of its error for a random walk input (1), or of its error for a constant input (2).
* **fcn_AVAR_mseMA** calculates the MSE of a moving average filter, for a random walk input (1) or a constant input (2). For a constant input the MSE changes with time, so a time vector is needed too.

### Shared Allan variance functions

* **fcn_AVAR_avar** estimates the AVAR of a signal by the direct method.
* **fcn_AVAR_favar** estimates the same AVAR by a faster, recursive method, for signals of length 2^p+1.
* **fcn_AVAR_avarEmpiricalConfidenceCurves** estimates AVAR with its lower and upper confidence bounds.
* **fcn_AVAR_empiricalDOFofAVARofNoise** calculates the degrees of freedom behind those bounds.
* **fcn_AVAR_avarWhiteNoise** and **fcn_AVAR_avarRandomWalk** calculate the AVAR of each noise type.
* **fcn_AVAR_RDeltaWhiteNoise** and **fcn_AVAR_RDeltaRandomWalk** calculate the auto-correlations that `fcn_AVAR_avarMA` is built from.
* **fcn_AVAR_generateWhiteNoise** and **fcn_AVAR_generateRandomWalk** synthesize noise.
* **fcn_AVAR_plotCompareAvar** plots two AVAR curves together.
* **fcn_AVAR_checkInputsToFunctions** checks the inputs of the functions above.

Correlation intervals and window lengths are counted in samples. `fcn_AVAR_avarWhiteNoise`, `fcn_AVAR_avarRandomWalk` and `fcn_AVAR_plotCompareAvar` take correlation time in seconds instead.

[Back to top](#featureextraction_allanvariance_mafilter)

***

## Usage

### General Usage

Each function has a header that explains its inputs and outputs. To read it, type for example:

```Matlab
help fcn_AVAR_avarMA
```

Many functions have a test script, named `script_test_` followed by the function's name, such as:

```Matlab
script_test_fcn_AVAR_avarMA
```

### Analysis scripts

| Script | What it shows |
|---|---|
| `script_AVAR_analyzeRWinMAfilter` | Random walk input: AVAR of the error, its area, and the MSE, against window length. Repeats the run 100 times, so it takes a while. |
| `script_AVAR_analyzeCONSTANTinMAfilter` | The same analysis for a constant input, with one run |
| `script_AVAR_mseRWinMAfilter` | For a random walk input, the MSE does not depend on time (100 runs) |
| `script_AVAR_demonstrateAVAROfMA` | What a moving average does to a signal and to its AVAR |
| `script_AVAR_demonstrateAreaOfAVAR` | Two ways to measure the area under an AVAR curve |
| `script_AVAR_effectOfNoiseRatio` | How the balance of white noise and random walk changes the AVAR curve |
| `script_AVAR_effectOfSamplingFrequency` | How the sampling frequency changes the AVAR curve |

[Back to top](#featureextraction_allanvariance_mafilter)

***

## License

Distributed under the MIT License. See `LICENSE` for more information.

***

## Major release versions

This code is still in development (alpha testing).

***

## Contact

Sean Brennan - sbrennan@psu.edu

The analysis code was written by Satya Prasad.

Project Link: <https://github.com/ivsg-psu/FeatureExtraction_AllanVariance_MAfilter>

[Back to top](#featureextraction_allanvariance_mafilter)
