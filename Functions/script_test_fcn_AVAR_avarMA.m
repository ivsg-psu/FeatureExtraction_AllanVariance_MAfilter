%% script_test_fcn_AVAR_avarMA.m
% This script tests 'fcn_AVAR_avarMA'. Expected values come from known
% closed forms, or are found sample by sample, by adding up how much each
% random step of the noise contributes to the Allan variance (AVAR).
%
% This script was written on 2026_12_24 by Sean Brennan (drafted with Claude)
% Questions or comments? sbrennan@psu.edu
%
% REVISION HISTORY:
%
% 2026_12_24 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_avarMA
%   % * First version

%% Set up the workspace
close all

%% DEMO cases (1XXXX)

%% DEMO 10001: AVAR of the output of a moving average filter, with a plot
power_spectral_density  = 0.0004;     % strength of the white noise [unit^2 s]
random_walk_coefficient = 0.02;       % strength of the random walk [unit/sqrt(s)]
list_of_correlation_intervals = 2.^(0:10)'; % averaging lengths [samples]
window_length           = 4;          % length of the moving average [samples]
sampling_interval       = 0.02;       % time between samples [s]
noise_model             = 0;          % 0: AVAR of the filter's output
figNum                  = 10001;      % figure to plot into

allan_variance = fcn_AVAR_avarMA(power_spectral_density,random_walk_coefficient,list_of_correlation_intervals,window_length,sampling_interval,noise_model,figNum);

assert(isequal(size(allan_variance),size(list_of_correlation_intervals)))
assert(all(allan_variance>0))
assert(isscalar(findall(groot,'Type','figure','Number',figNum)))

%% TEST cases (2XXXX)

%% TEST 20001: with a window of 1 the filter does nothing (models 0 and 2)
% So the AVAR is that of the input: white noise plus random walk
intervals = 2.^(0:10)';
expected  = fcn_AVAR_avarWhiteNoise(0.0004,intervals*0.02) + ...
            fcn_AVAR_avarRandomWalk(0.02,intervals*0.02);
for noise_model = [0 2]
    calculated = fcn_AVAR_avarMA(0.0004,0.02,intervals,1,0.02,noise_model);
    assert(max(abs(calculated./expected-1))<1e-10)
end

%% TEST 20002: with a window of 1, model 1 leaves only the white noise
calculated = fcn_AVAR_avarMA(0.0004,0.02,intervals,1,0.02,1);
expected   = fcn_AVAR_avarWhiteNoise(0.0004,intervals*0.02);
assert(max(abs(calculated./expected-1))<1e-10)

%% TEST 20003: all models match the sample by sample value
% The function treats the random walk as continuous in time, so long windows
% and intervals are used, where samples and continuous time nearly agree.
window_length = 128;
intervals     = [64; 128; 256];
for noise_model = 0:2
    calculated = fcn_AVAR_avarMA(0.0004,0.02,intervals,window_length,0.02,noise_model);
    expected   = fcn_INTERNAL_expectedAVAR(0.0004,0.02,intervals,window_length,0.02,noise_model);
    fprintf(1,'Model %d: largest relative difference %.2g\n',noise_model,max(abs(calculated./expected-1)));
    assert(max(abs(calculated./expected-1))<0.01)
end

%% FAST cases (8XXXX)
% None: this function has no fast mode.

%% BUG cases

%% BUG W007: with the debug flag on and no figure number, the plot failed
% The flag is set inside the function, so a temporary copy with it on is run
fcn_INTERNAL_runWithDebugOn();

%% Fail conditions
if 1==0
    % Too few inputs
    fcn_AVAR_avarMA(0.0004,0.02,intervals,4,0.02);
end

%% Functions follow
function expected = fcn_INTERNAL_expectedAVAR(power_spectral_density,...
                    random_walk_coefficient,intervals,window_length,sampling_interval,noise_model)
% AVAR is half the mean squared difference of two neighboring averages. That
% difference is a weighted sum of independent random values, so its mean
% square is the variance of one value times the sum of the squared weights.
average_weights = ones(1,window_length)/window_length;
if 1==noise_model
    % Error: the random walk minus the filter's output
    random_walk_weights = [1 zeros(1,window_length-1)]-average_weights;
else
    random_walk_weights = average_weights;
end
expected = zeros(size(intervals));
for i = 1:numel(intervals)
    m = intervals(i);
    difference_weights = [ones(1,m) -ones(1,m)]/m;
    white_weights = conv(average_weights,difference_weights);
    % A random walk is the running sum of its steps, so its weights are summed
    step_weights  = cumsum(conv(random_walk_weights,difference_weights));
    expected(i) = 0.5*power_spectral_density/sampling_interval*sum(white_weights.^2) + ...
                  0.5*random_walk_coefficient^2*sampling_interval*sum(step_weights.^2);
end
end % Ends fcn_INTERNAL_expectedAVAR

function fcn_INTERNAL_runWithDebugOn()
% Runs a temporary copy of the function with its debug flag on, then removes it
copy_name   = 'fcn_AVAR_avarMA_debugCopy';
copy_folder = tempname;
mkdir(copy_folder);
addpath(copy_folder);
cleanup = onCleanup(@() fcn_INTERNAL_removeFolder(copy_folder)); %#ok<NASGU>
code_text = fileread(which('fcn_AVAR_avarMA'));
code_text = strrep(code_text,'fcn_AVAR_avarMA(',[copy_name '(']);
code_text = strrep(code_text,'flag_do_debug = 0;','flag_do_debug = 1;');
fid = fopen(fullfile(copy_folder,[copy_name '.m']),'w');
fwrite(fid,code_text);
fclose(fid);
rehash % so that MATLAB sees the file just written
allan_variance = feval(copy_name,0.0004,0.02,[1; 2; 4],4,0.02,0);
assert(isequal(size(allan_variance),[3 1]))
end % Ends fcn_INTERNAL_runWithDebugOn

function fcn_INTERNAL_removeFolder(folder)
% Takes the temporary folder off the path, then deletes it
rmpath(folder);
rmdir(folder,'s');
end % Ends fcn_INTERNAL_removeFolder
