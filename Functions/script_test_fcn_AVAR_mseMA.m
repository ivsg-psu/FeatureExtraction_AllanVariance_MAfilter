%% script_test_fcn_AVAR_mseMA.m
% This script tests 'fcn_AVAR_mseMA'. The expected values do not reuse the
% function's formulas: they are found sample by sample, by adding up how much
% each random step of the noise contributes to the filter's error.
%
% This script was written on 2026_12_24 by Sean Brennan (drafted with Claude)
% Questions or comments? sbrennan@psu.edu
%
% REVISION HISTORY:
%
% 2026_12_24 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_mseMA
%   % * First version

%% Set up the workspace
close all

%% DEMO cases (1XXXX)

%% DEMO 10001: random walk input corrupted by white noise
power_spectral_density  = 0.0004; % strength of the white noise [unit^2 s]
random_walk_coefficient = 0.02;   % strength of the random walk [unit/sqrt(s)]
window_length           = 64;     % length of the moving average [samples]
sampling_interval       = 0.02;   % time between samples [s]
noise_model             = 1;      % 1: random walk input corrupted by white noise

mean_squared_error = fcn_AVAR_mseMA(power_spectral_density,random_walk_coefficient,window_length,sampling_interval,noise_model);

assert(isnumeric(mean_squared_error) && isscalar(mean_squared_error))
assert(mean_squared_error>0)

%% DEMO 10002: constant input corrupted by random walk and white noise
time_vector = (0:0.02:100)'; % times at which the error is wanted [s]
noise_model = 2;             % 2: constant input corrupted by random walk and white noise

mean_squared_error = fcn_AVAR_mseMA(power_spectral_density,random_walk_coefficient,window_length,sampling_interval,noise_model,time_vector);

assert(isequal(size(mean_squared_error),size(time_vector)))

%% TEST cases (2XXXX)

%% TEST 20001: model 1 matches the sample by sample value
window_length = 1024;
calculated = fcn_AVAR_mseMA(0.0004,0.02,window_length,0.02,1);
% The error at the newest sample is x(k) minus the window's average, so the
% random step j samples back counts with weight j/window_length
step_weights = (1:window_length-1)'/window_length;
expected = 0.0004/(window_length*0.02) + 0.02^2*0.02*sum(step_weights.^2);
assert(abs(calculated/expected-1)<0.01)

%% TEST 20002: model 2, window full, matches the sample by sample value
window_length = 1024;
time_step     = 4096;
calculated = fcn_AVAR_mseMA(0.0004,0.02,window_length,0.02,2,time_step*0.02);
expected   = fcn_INTERNAL_expectedConstantInputMSE(0.0004,0.02,window_length,0.02,time_step);
assert(abs(calculated/expected-1)<0.01)

%% FAST cases (8XXXX)
% None: this function has no fast mode.

%% BUG cases

%% BUG W006: at early times, before the window is full, model 2 went negative
% The random walk is zero at time 0 and the filter has samples from before
% time 0, as in script_AVAR_analyzeCONSTANTinMAfilter.
window_length = 1024;
for time_step = [0 1 256 512 1023 1024]
    calculated = fcn_AVAR_mseMA(0.0004,0.02,window_length,0.02,2,time_step*0.02);
    expected   = fcn_INTERNAL_expectedConstantInputMSE(0.0004,0.02,window_length,0.02,time_step);
    fprintf(1,'W006 time step %4d: calculated %9.6f, expected %9.6f\n',time_step,calculated,expected);
    assert(calculated>=0)
    assert(abs(calculated/expected-1)<0.01)
end

%% Fail conditions
if 1==0
    % Too few inputs
    fcn_AVAR_mseMA(0.0004,0.02,64,0.02);
end

%% Functions follow
function expected = fcn_INTERNAL_expectedConstantInputMSE(power_spectral_density,...
                    random_walk_coefficient,window_length,sampling_interval,time_step)
% Mean of the squared error of the window's average, when the random walk is
% zero at sample 0 and also exists before it.
window_samples = (time_step-window_length+1:time_step)'; % samples in the window
random_steps   = min([window_samples; 0])+1:max([window_samples; 1]); % step s joins samples s-1 and s
% A sample after 0 holds all steps from 1 up to itself; a sample before 0
% holds, with a minus sign, all steps from the next one up to 0
contribution = (random_steps>=1 & window_samples>=random_steps) - ...
               (random_steps<=0 & window_samples<random_steps);
step_weights = mean(contribution,1);
expected = power_spectral_density/(window_length*sampling_interval) + ...
           random_walk_coefficient^2*sampling_interval*sum(step_weights.^2);
end % Ends fcn_INTERNAL_expectedConstantInputMSE
