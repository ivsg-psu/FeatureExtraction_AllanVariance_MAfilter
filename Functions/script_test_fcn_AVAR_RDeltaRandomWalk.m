%% script_test_fcn_AVAR_RDeltaRandomWalk.m
% This script tests 'fcn_AVAR_RDeltaRandomWalk'. Expected values are found
% sample by sample, by adding up how much each random step contributes.
%
% This script was written on 2026_12_25 by Sean Brennan (drafted with Claude)
% Questions or comments? sbrennan@psu.edu
%
% REVISION HISTORY:
%
% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_RDeltaRandomWalk
%   % * First version

%% Set up the workspace
close all

%% DEMO cases (1XXXX)

%% DEMO 10001: the auto-correlation at a lag of 3 samples
random_walk_coefficient       = 0.02;       % strength of the random walk [unit/sqrt(s)]
list_of_correlation_intervals = 2.^(0:6)';  % averaging lengths [samples]
lag                           = 3;          % distance between the two differences [samples]
sampling_interval             = 0.02;       % time between samples [s]

R_delta = fcn_AVAR_RDeltaRandomWalk(random_walk_coefficient,list_of_correlation_intervals,lag,sampling_interval);

assert(isequal(size(R_delta),size(list_of_correlation_intervals)))

%% TEST cases (2XXXX)

%% TEST 20001: matches the sample by sample value
% The function treats the random walk as continuous in time, so a long
% interval is used, where samples and continuous time nearly agree
m = 256;
largest = fcn_AVAR_RDeltaRandomWalk(0.02,m,0,0.02); % the value at lag 0
for lag = [0 1 64 255 256 300 511 512 600]
    calculated = fcn_AVAR_RDeltaRandomWalk(0.02,m,lag,0.02);
    % A random walk is the running sum of its steps, so weights are summed
    weights  = cumsum([ones(1,m) -ones(1,m)]/m);
    expected = 0.02^2*0.02*sum([weights zeros(1,lag)].*[zeros(1,lag) weights]);
    assert(abs(calculated-expected)<1e-3*largest)
end

%% FAST cases (8XXXX)
% None: this function has no fast mode.

%% BUG cases

%% BUG W009: a wrong lag must be an error, whichever input checker is installed
for bad_lag = {-1, 1.5, [1 2], 'a'}
    flag_errored = false;
    try
        fcn_AVAR_RDeltaRandomWalk(0.02,[1;2;4],bad_lag{1},0.02);
    catch ME
        flag_errored = strcmp(ME.identifier,'MAFilter:RDeltaRandomWalk:badLag');
    end
    assert(flag_errored)
end

%% Fail conditions
if 1==0
    % Too few inputs
    fcn_AVAR_RDeltaRandomWalk(0.02,[1;2;4],0);
end
