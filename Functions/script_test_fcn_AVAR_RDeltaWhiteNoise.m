%% script_test_fcn_AVAR_RDeltaWhiteNoise.m
% This script tests 'fcn_AVAR_RDeltaWhiteNoise'. Expected values are found
% sample by sample, by adding up how much each random value contributes.
%
% This script was written on 2026_12_25 by Sean Brennan (drafted with Claude)
% Questions or comments? sbrennan@psu.edu
%
% REVISION HISTORY:
%
% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_RDeltaWhiteNoise
%   % * First version

%% Set up the workspace
close all

%% DEMO cases (1XXXX)

%% DEMO 10001: the auto-correlation at a lag of 3 samples
power_spectral_density        = 0.0004;     % strength of the white noise [unit^2 s]
list_of_correlation_intervals = 2.^(0:6)';  % averaging lengths [samples]
lag                           = 3;          % distance between the two differences [samples]
sampling_interval             = 0.02;       % time between samples [s]

R_delta = fcn_AVAR_RDeltaWhiteNoise(power_spectral_density,list_of_correlation_intervals,lag,sampling_interval);

assert(isequal(size(R_delta),size(list_of_correlation_intervals)))

%% TEST cases (2XXXX)

%% TEST 20001: matches the sample by sample value at every lag
for m = [1 4 16]
    for lag = 0:2*m+1
        calculated = fcn_AVAR_RDeltaWhiteNoise(0.0004,m,lag,0.02);
        % The two differences, lag samples apart, as weights on the noise
        weights  = [ones(1,m) -ones(1,m)]/m;
        expected = 0.0004/0.02*sum([weights zeros(1,lag)].*[zeros(1,lag) weights]);
        assert(abs(calculated-expected)<1e-12)
    end
end

%% FAST cases (8XXXX)
% None: this function has no fast mode.

%% BUG cases

%% BUG W009: a wrong lag must be an error, whichever input checker is installed
for bad_lag = {-1, 1.5, [1 2], 'a'}
    flag_errored = false;
    try
        fcn_AVAR_RDeltaWhiteNoise(0.0004,[1;2;4],bad_lag{1},0.02);
    catch ME
        flag_errored = strcmp(ME.identifier,'MAFilter:RDeltaWhiteNoise:badLag');
    end
    assert(flag_errored)
end

%% Fail conditions
if 1==0
    % Too few inputs
    fcn_AVAR_RDeltaWhiteNoise(0.0004,[1;2;4],0);
end
