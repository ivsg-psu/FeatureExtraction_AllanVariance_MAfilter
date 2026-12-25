%% script_demo_MAFilter_chooseWindow
% Demo: the area under the Allan variance (AVAR) curve of the filter's
% error, from one run, compared with the mean squared error (MSE), as ways
% to choose the window length of a moving average filter.
% DRAFT: not yet seen by Sean.
%
% How to run: first run script_demo_MAFilter from the repo root (it puts
% this repo's folders on the path), then either choose this demo from its
% menu, or type:
%       script_demo_MAFilter_chooseWindow
% To open it at a chosen panel (as an explanation file may ask), set
% demoStartPanel first:
%       demoStartPanel = 3; script_demo_MAFilter_chooseWindow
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
secondsPerStep  = 3;             % how long each step shows while playing
secondsPerCurve = 1;             % how long each window's curve shows
powerSpectralDensity  = 0.0004;  % strength of the white noise [unit^2 s]
randomWalkCoefficient = 0.02;    % strength of the random walk [unit/sqrt(s)]
samplingFrequency = 50;          % [Hz]
numSamples        = 2^16;        % a power of 2, as fcn_AVAR_favar needs
listOfWindows     = 2.^(0:12)';  % window lengths to try [samples]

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
goalText = sprintf('%s: choose the window from the area under an AVAR curve', demoLabel);
if exist('demoStartPanel','var')
	startPanel = demoStartPanel;
	clear demoStartPanel
else
	startPanel = 1;
end

%% The work: every result the panels show, computed first
samplingInterval = 1/samplingFrequency; % [s]
listOfIntervals  = 2.^(0:log2(numSamples)-3)'; % averaging lengths [samples]

% The signals. Extra samples come first, so the longest window is full. The
% user's own random numbers are put back after.
userRandomState = rng;
rng(1,'twister');
numExtra   = listOfWindows(end)-1;
trueSignal = fcn_AVAR_generateRandomWalk(randomWalkCoefficient,samplingFrequency,numSamples+numExtra);
whiteNoise = fcn_AVAR_generateWhiteNoise(powerSpectralDensity,samplingFrequency,numSamples+numExtra);
rng(userRandomState);
measuredSignal = trueSignal + whiteNoise;

% For each window: the filter's error, the AVAR of that error, the area
% under it (trapezoids, one unit wide per doubling of the interval, as in
% script_AVAR_analyzeRWinMAfilter), and the MSE from the formula
numWindows = numel(listOfWindows);
errorAVAR     = zeros(numel(listOfIntervals),numWindows);
calculatedMSE = zeros(numWindows,1);
for ith_window = 1:numWindows
	windowLength = listOfWindows(ith_window);
	filterError = trueSignal - filter(ones(1,windowLength)/windowLength,1,measuredSignal);
	filterError = filterError(numExtra+1:end);
	errorAVAR(:,ith_window) = fcn_AVAR_favar([filterError; 0],listOfIntervals);
	calculatedMSE(ith_window) = fcn_AVAR_mseMA(powerSpectralDensity,randomWalkCoefficient,windowLength,samplingInterval,1);
end
areaOfAVAR = sum(0.5*(errorAVAR(1:end-1,:)+errorAVAR(2:end,:)),1)';
[~, bestAreaIndex] = min(areaOfAVAR);
[~, bestMSEIndex]  = min(calculatedMSE);
bestWindowByArea = listOfWindows(bestAreaIndex);
bestWindowByMSE  = listOfWindows(bestMSEIndex);
if bestWindowByArea == bestWindowByMSE
	summaryText = sprintf('Panel 6 (summary): of the windows tried, both choose M = %d.', bestWindowByArea);
else
	summaryText = sprintf('Panel 6 (summary): the area chooses M = %d, the mean squared error M = %d.', bestWindowByArea, bestWindowByMSE);
end

% What the drawing function needs, in one structure
sceneData.ListOfIntervals = listOfIntervals;
sceneData.ListOfWindows = listOfWindows;
sceneData.ErrorAVAR = errorAVAR;
sceneData.AreaOfAVAR = areaOfAVAR;
sceneData.CalculatedMSE = calculatedMSE;
sceneData.BestAreaIndex = bestAreaIndex;
sceneData.BestMSEIndex = bestMSEIndex;

%% The panels: one per step of the story
drawStage = @(stage) @(demoAxes, stepIndex) fcn_INTERNAL_drawScene(demoAxes, sceneData, stage, stepIndex);
panels = [ ...
	fcn_INTERNAL_makePanel({'Panel 1 (goal): choose a window length from one run, by the Allan variance of the filter''s error'}, ...
	1, secondsPerStep, drawStage(1)); ...
	fcn_INTERNAL_makePanel({'Panel 2 (setup): a random walk with white noise goes through the filter; error = true signal - output'; ...
	'This is the Allan variance of the error with no filtering (M = 1)'}, ...
	1, secondsPerStep, drawStage(2)); ...
	fcn_INTERNAL_makePanel({'Panel 3: one curve for each window length, the newest in red'}, ...
	numWindows, secondsPerCurve, drawStage(3)); ...
	fcn_INTERNAL_makePanel({'Panel 4: the area under each curve, against window length'}, ...
	1, secondsPerStep, drawStage(4)); ...
	fcn_INTERNAL_makePanel({'Panel 5: the mean squared error, from the formula in fcn_AVAR_mseMA, turns at about the same place'}, ...
	1, secondsPerStep, drawStage(5)); ...
	fcn_INTERNAL_makePanel({summaryText; ...
	'Notice: only the place of the lowest point is compared; the two curves measure different things.'; ...
	['Press the ' char(215) ' button (or q) to end the demo; the arrow keys step back and forward through it.']}, ...
	1, secondsPerStep, drawStage(6))];

%% Play the panels
fcn_MAFilter_demoPanels(panels, Goal=goalText, FigureTag='script_demo_MAFilter_chooseWindow', StartPanel=startPanel);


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
% Draws one stage into cleared axes: 1 the goal, 2 the first AVAR curve, 3
% the curves up to window stepIndex, 4 the area against window length, 5 the
% MSE with it, 6 the lowest points marked
stepLines = {};
grid(demoAxes,'on');
set(demoAxes,'XScale','log','YScale','log');

if stage <= 3
	xlim(demoAxes, sceneData.ListOfIntervals([1 end]));
	ylim(demoAxes, [min(sceneData.ErrorAVAR(:)) max(sceneData.ErrorAVAR(:))]);
	xlabel(demoAxes,'correlation interval (samples)');
	ylabel(demoAxes,'Allan variance of the error (unit^2)');
	if stage >= 2
		if 2 == stage
			newestIndex = 1;
		else
			newestIndex = stepIndex;
		end
		for ith_window = 1:newestIndex-1
			plot(demoAxes, sceneData.ListOfIntervals, sceneData.ErrorAVAR(:,ith_window), '-', 'Color', [0.7 0.7 0.7], 'LineWidth', 1);
		end
		plot(demoAxes, sceneData.ListOfIntervals, sceneData.ErrorAVAR(:,newestIndex), '-', 'Color', [0.8 0.2 0.1], 'LineWidth', 2.5);
		if 3 == stage
			stepLines = {sprintf('M = %d samples: area under the curve %.2g', sceneData.ListOfWindows(newestIndex), sceneData.AreaOfAVAR(newestIndex))};
		end
	end
else
	xlim(demoAxes, sceneData.ListOfWindows([1 end]));
	ylim(demoAxes, [min(sceneData.CalculatedMSE)/2 max(sceneData.AreaOfAVAR)*2]);
	xlabel(demoAxes,'window length M (samples)');
	ylabel(demoAxes,'area or error (unit^2)');
	plot(demoAxes, sceneData.ListOfWindows, sceneData.AreaOfAVAR, 'o-', 'Color', [0.8 0.2 0.1], 'LineWidth', 2, ...
		'DisplayName', 'Area under AVAR, one run');
	if stage >= 5
		plot(demoAxes, sceneData.ListOfWindows, sceneData.CalculatedMSE, 's--', 'Color', [0.1 0.45 0.8], 'LineWidth', 2, ...
			'DisplayName', 'Mean squared error, calculated');
	end
	if stage >= 6
		plot(demoAxes, sceneData.ListOfWindows([sceneData.BestAreaIndex sceneData.BestMSEIndex]), ...
			[sceneData.AreaOfAVAR(sceneData.BestAreaIndex) sceneData.CalculatedMSE(sceneData.BestMSEIndex)], 'p', ...
			'MarkerSize', 18, 'MarkerFaceColor', [1 0.8 0.2], 'MarkerEdgeColor', 'k', 'DisplayName', 'Lowest points');
	end
	legend(demoAxes);
end
end % Ends fcn_INTERNAL_drawScene
