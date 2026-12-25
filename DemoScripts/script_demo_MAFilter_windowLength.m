%% script_demo_MAFilter_windowLength
% Demo: how the window length of a moving average filter changes its error,
% for a signal that wanders (a random walk) and is measured with white noise.
% DRAFT: not yet seen by Sean.
%
% How to run: first run script_demo_MAFilter from the repo root (it puts
% this repo's folders on the path), then either choose this demo from its
% menu, or type:
%       script_demo_MAFilter_windowLength
% To open it at a chosen panel (as an explanation file may ask), set
% demoStartPanel first:
%       demoStartPanel = 4; script_demo_MAFilter_windowLength
%
% It shows its work as panels in one figure, played by
% fcn_MAFilter_demoPanels. It prints nothing to the Command Window. It ends
% when the reader presses Close (or q, or Escape) or closes the figure.
%
% This script was written on 2026_12_25 by S. Brennan (drafted with Claude)
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: demo script v2.1 (2026-12-22)

% REVISION HISTORY:
%
% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - First write of the script (W012)

% TO-DO:
%
% 2026_12_25 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)


%% Settings for this demo
secondsPerStep   = 3;            % how long each step shows while playing
secondsPerWindow = 1.5;          % how long each window length shows
powerSpectralDensity  = 0.0004;  % strength of the white noise [unit^2 s]
randomWalkCoefficient = 0.02;    % strength of the random walk [unit/sqrt(s)]
samplingFrequency = 50;          % [Hz]
numSamples        = 2^12;        % samples shown
listOfWindows     = 2.^(0:10)';  % window lengths to try [samples]

%% Check that this repo is set up
% Demo scripts use the repo's functions, so the path must be set first.
if ~exist('fcn_AVAR_mseMA','file') || ~exist('fcn_MAFilter_demoPanels','file')
	error('Run script_demo_MAFilter first, from the repo root: it puts this repo''s folders on the path.');
end

%% The goal, and the panel to start at
% The menu sets demoMenuChoice just before it runs this script, so the
% figure carries the option's number. A reader (or an explanation file)
% may set demoStartPanel to open the demo at that panel.
if exist('demoMenuChoice','var')
	demoLabel = sprintf('Demo %s', demoMenuChoice);
	clear demoMenuChoice
else
	demoLabel = 'Demo';
end
goalText = sprintf('%s: how long should a moving average window be?', demoLabel);
if exist('demoStartPanel','var')
	startPanel = demoStartPanel;
	clear demoStartPanel
else
	startPanel = 1;
end

%% The work: every result the panels show, computed first
samplingInterval = 1/samplingFrequency; % [s]
timeValues = samplingInterval*(0:numSamples-1)';

% The signals. Extra samples come first, so the longest window is full from
% the first sample shown. The user's own random numbers are put back after.
userRandomState = rng;
rng(1,'twister');
numExtra    = listOfWindows(end)-1;
trueLong    = fcn_AVAR_generateRandomWalk(randomWalkCoefficient,samplingFrequency,numSamples+numExtra);
whiteNoise  = fcn_AVAR_generateWhiteNoise(powerSpectralDensity,samplingFrequency,numSamples+numExtra);
rng(userRandomState);
trueLong     = trueLong - trueLong(numExtra+1); % zero at the first sample shown
measuredLong = trueLong + whiteNoise;
trueSignal     = trueLong(numExtra+1:end);
measuredSignal = measuredLong(numExtra+1:end);

% The filter's output and error, for each window length
numWindows = numel(listOfWindows);
filteredSignals = zeros(numSamples,numWindows);
measuredMSE     = zeros(numWindows,1);
calculatedMSE   = zeros(numWindows,1);
for ith_window = 1:numWindows
	windowLength = listOfWindows(ith_window);
	filteredLong = filter(ones(1,windowLength)/windowLength,1,measuredLong);
	filteredSignals(:,ith_window) = filteredLong(numExtra+1:end);
	measuredMSE(ith_window)   = mean((filteredSignals(:,ith_window)-trueSignal).^2);
	calculatedMSE(ith_window) = fcn_AVAR_mseMA(powerSpectralDensity,randomWalkCoefficient,windowLength,samplingInterval,1);
end
[~, bestIndex] = min(measuredMSE);

% What the drawing function needs, in one structure
sceneData.TimeValues = timeValues;
sceneData.TrueSignal = trueSignal;
sceneData.MeasuredSignal = measuredSignal;
sceneData.FilteredSignals = filteredSignals;
sceneData.ListOfWindows = listOfWindows;
sceneData.MeasuredMSE = measuredMSE;
sceneData.CalculatedMSE = calculatedMSE;
sceneData.BestIndex = bestIndex;

%% The panels: one per step of the story
drawStage = @(stage) @(demoAxes, stepIndex) fcn_INTERNAL_drawScene(demoAxes, sceneData, stage, stepIndex);
panels = [ ...
	fcn_INTERNAL_makePanel({'Panel 1 (goal): find the window length that gives the smallest error'}, ...
	1, secondsPerStep, drawStage(1)); ...
	fcn_INTERNAL_makePanel({'Panel 2 (setup): the true signal wanders at random (a random walk)'}, ...
	1, secondsPerStep, drawStage(2)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 3: each measurement adds white noise (standard deviation %.2f)', sqrt(powerSpectralDensity*samplingFrequency))}, ...
	1, secondsPerStep, drawStage(3)); ...
	fcn_INTERNAL_makePanel({'Panel 4: the average of the last M measurements, with M doubling at each step'}, ...
	numWindows, secondsPerWindow, drawStage(4)); ...
	fcn_INTERNAL_makePanel({'Panel 5: a short window lets noise through, and a long window lags behind the signal'}, ...
	1, secondsPerStep, drawStage(5)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 6 (summary): of the windows tried, M = %d has the smallest error in this run.', listOfWindows(bestIndex)); ...
	'Notice: the measured error follows the formula in fcn_AVAR_mseMA; one short run does not match it exactly.'; ...
	['Press the ' char(215) ' button (or q) to end the demo; the arrow keys step back and forward through it.']}, ...
	1, secondsPerStep, drawStage(6))];

%% Play the panels
fcn_MAFilter_demoPanels(panels, Goal=goalText, FigureTag='script_demo_MAFilter_windowLength', StartPanel=startPanel);


%% Functions follow
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   ______                _   _
%  |  ____|              | | (_)
%  | |__ _   _ _ __   ___| |_ _  ___  _ __  ___
%  |  __| | | | '_ \ / __| __| |/ _ \| '_ \/ __|
%  | |  | |_| | | | | (__| |_| | (_) | | | \__ \
%  |_|   \__,_|_| |_|\___|\__|_|\___/|_| |_|___/
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=Functions
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% fcn_INTERNAL_makePanel
function panel = fcn_INTERNAL_makePanel(lines, numSteps, secondsPerStep, drawFunction)
% One panel, with the fields fcn_MAFilter_demoPanels reads
panel.Lines = lines;
panel.Nsteps = numSteps;
panel.Seconds = secondsPerStep;
panel.DrawFcn = drawFunction;
end % Ends fcn_INTERNAL_makePanel

%% fcn_INTERNAL_drawScene
function stepLines = fcn_INTERNAL_drawScene(demoAxes, sceneData, stage, stepIndex)
% Draws one stage into cleared axes: 1 the goal, 2 the true signal, 3 the
% measurements, 4 the filter's output (stepIndex is the window), 5 the error
% against window length, 6 the same with the best window marked
stepLines = {};
grid(demoAxes,'on');

if stage <= 4
	xlim(demoAxes,[0 sceneData.TimeValues(end)]);
	ylim(demoAxes,[min(sceneData.MeasuredSignal) max(sceneData.MeasuredSignal)]);
	xlabel(demoAxes,'time (s)');
	ylabel(demoAxes,'signal (unit)');
	if stage >= 3
		plot(demoAxes, sceneData.TimeValues, sceneData.MeasuredSignal, '.', 'Color', [0.65 0.75 0.95], 'MarkerSize', 4, ...
			'DisplayName', 'Measured: true + noise');
	end
	if stage >= 2
		plot(demoAxes, sceneData.TimeValues, sceneData.TrueSignal, '-', 'Color', [0.4 0.4 0.4], 'LineWidth', 2.5, ...
			'DisplayName', 'True signal');
	end
	if 4 == stage
		plot(demoAxes, sceneData.TimeValues, sceneData.FilteredSignals(:,stepIndex), '-', 'Color', [0.8 0.2 0.1], 'LineWidth', 1.2, ...
			'DisplayName', 'Filter output');
		stepLines = {sprintf('M = %d samples: RMS error %.3f', sceneData.ListOfWindows(stepIndex), sqrt(sceneData.MeasuredMSE(stepIndex)))};
	end
	if stage >= 2
		legend(demoAxes);
	end
else
	set(demoAxes,'XScale','log','YScale','log');
	xlim(demoAxes, sceneData.ListOfWindows([1 end]));
	ylim(demoAxes, [min(sceneData.CalculatedMSE)/2 max(sceneData.CalculatedMSE)*2]);
	xlabel(demoAxes,'window length M (samples)');
	ylabel(demoAxes,'mean squared error (unit^2)');
	plot(demoAxes, sceneData.ListOfWindows, sceneData.CalculatedMSE, '-', 'Color', [0.4 0.4 0.4], 'LineWidth', 2.5, ...
		'DisplayName', 'Calculated, fcn\_AVAR\_mseMA');
	plot(demoAxes, sceneData.ListOfWindows, sceneData.MeasuredMSE, 'o--', 'Color', [0.8 0.2 0.1], 'LineWidth', 1.2, ...
		'DisplayName', 'Measured in this run');
	if stage >= 6
		plot(demoAxes, sceneData.ListOfWindows(sceneData.BestIndex), sceneData.MeasuredMSE(sceneData.BestIndex), 'p', ...
			'MarkerSize', 18, 'MarkerFaceColor', [1 0.8 0.2], 'MarkerEdgeColor', 'k', ...
			'DisplayName', sprintf('Smallest measured: M = %d', sceneData.ListOfWindows(sceneData.BestIndex)));
	end
	legend(demoAxes);
end
end % Ends fcn_INTERNAL_drawScene
