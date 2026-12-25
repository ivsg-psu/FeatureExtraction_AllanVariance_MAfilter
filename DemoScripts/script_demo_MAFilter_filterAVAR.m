%% script_demo_MAFilter_filterAVAR
% Demo: what a moving average filter does to the Allan variance (AVAR) of a
% signal, estimated from samples and calculated from the noise parameters.
% DRAFT: not yet seen by Sean.
%
% How to run: first run script_demo_MAFilter from the repo root (it puts
% this repo's folders on the path), then either choose this demo from its
% menu, or type:
%       script_demo_MAFilter_filterAVAR
% To open it at a chosen panel (as an explanation file may ask), set
% demoStartPanel first:
%       demoStartPanel = 4; script_demo_MAFilter_filterAVAR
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
secondsPerStep = 3;              % how long each step shows while playing
powerSpectralDensity  = 0.0004;  % strength of the white noise [unit^2 s]
randomWalkCoefficient = 0.02;    % strength of the random walk [unit/sqrt(s)]
samplingFrequency = 50;          % [Hz]
numSamples        = 2^16;        % a power of 2, as fcn_AVAR_favar needs
listOfWindows     = [1; 4; 64];  % window lengths [samples]; 1 is the input itself

%% Check that this repo is set up
% Demo scripts use the repo's functions, so the path must be set first.
if ~exist('fcn_AVAR_avarMA','file') || ~exist('fcn_MAFilter_demoPanels','file')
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
goalText = sprintf('%s: what a moving average does to Allan variance', demoLabel);
if exist('demoStartPanel','var')
	startPanel = demoStartPanel;
	clear demoStartPanel
else
	startPanel = 1;
end

%% The work: every result the panels show, computed first
samplingInterval = 1/samplingFrequency; % [s]
listOfIntervals  = 2.^(0:log2(numSamples)-3)'; % averaging lengths [samples]

% The input: a random walk plus white noise. Extra samples come first, so
% the longest window is full. The user's own random numbers are put back.
userRandomState = rng;
rng(1,'twister');
numExtra    = max(listOfWindows)-1;
inputSignal = fcn_AVAR_generateRandomWalk(randomWalkCoefficient,samplingFrequency,numSamples+numExtra) + ...
	fcn_AVAR_generateWhiteNoise(powerSpectralDensity,samplingFrequency,numSamples+numExtra);
rng(userRandomState);

% The AVAR of the filter's output for each window: estimated from the
% samples, and calculated from the noise parameters (noise model 0). The
% last sample given to fcn_AVAR_favar is never used, so a 0 fills it.
numWindows = numel(listOfWindows);
estimatedAVAR  = zeros(numel(listOfIntervals),numWindows);
calculatedAVAR = zeros(numel(listOfIntervals),numWindows);
for ith_window = 1:numWindows
	windowLength = listOfWindows(ith_window);
	outputSignal = filter(ones(1,windowLength)/windowLength,1,inputSignal);
	outputSignal = outputSignal(numExtra+1:end);
	estimatedAVAR(:,ith_window)  = fcn_AVAR_favar([outputSignal; 0],listOfIntervals);
	calculatedAVAR(:,ith_window) = fcn_AVAR_avarMA(powerSpectralDensity,randomWalkCoefficient,listOfIntervals,windowLength,samplingInterval,0);
end
whitePart = fcn_AVAR_avarWhiteNoise(powerSpectralDensity,listOfIntervals*samplingInterval);
walkPart  = fcn_AVAR_avarRandomWalk(randomWalkCoefficient,listOfIntervals*samplingInterval);

% What the drawing function needs, in one structure
sceneData.ListOfIntervals = listOfIntervals;
sceneData.ListOfWindows = listOfWindows;
sceneData.EstimatedAVAR = estimatedAVAR;
sceneData.CalculatedAVAR = calculatedAVAR;
sceneData.WhitePart = whitePart;
sceneData.WalkPart = walkPart;

%% The panels: one per step of the story
drawStage = @(stage) @(demoAxes, stepIndex) fcn_INTERNAL_drawScene(demoAxes, sceneData, stage);
panels = [ ...
	fcn_INTERNAL_makePanel({'Panel 1 (goal): see which averaging lengths a moving average changes, and which it leaves alone'}, ...
	1, secondsPerStep, drawStage(1)); ...
	fcn_INTERNAL_makePanel({'Panel 2 (setup): the input is white noise plus a random walk; this is its Allan variance'; ...
	'White noise fades as more samples are averaged, and the random walk grows'}, ...
	1, secondsPerStep, drawStage(2)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 3: a window of %d samples lowers the short end of the curve', listOfWindows(2))}, ...
	1, secondsPerStep, drawStage(3)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 4: a window of %d samples lowers much more of it', listOfWindows(3))}, ...
	1, secondsPerStep, drawStage(4)); ...
	fcn_INTERNAL_makePanel({'Panel 5: the curves calculated by fcn_AVAR_avarMA, from the noise parameters alone (dashed)'; ...
	'They agree well, except at the longest intervals'}, ...
	1, secondsPerStep, drawStage(5)); ...
	fcn_INTERNAL_makePanel({'Panel 6 (summary): a moving average lowers AVAR at intervals shorter than its window, and hardly beyond.'; ...
	'Notice: at the right end the estimates scatter, since few long averages fit in one signal.'; ...
	['Press the ' char(215) ' button (or q) to end the demo; the arrow keys step back and forward through it.']}, ...
	1, secondsPerStep, drawStage(5))];

%% Play the panels
fcn_MAFilter_demoPanels(panels, Goal=goalText, FigureTag='script_demo_MAFilter_filterAVAR', StartPanel=startPanel);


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
function stepLines = fcn_INTERNAL_drawScene(demoAxes, sceneData, stage)
% Draws the scene up to a stage into cleared axes: 1 the goal, 2 the input,
% 3 the first window, 4 the second window, 5 the calculated curves
stepLines = {};
grid(demoAxes,'on');
set(demoAxes,'XScale','log','YScale','log');
xlim(demoAxes, sceneData.ListOfIntervals([1 end]));
ylim(demoAxes, [1e-6 1e-1]);
xlabel(demoAxes,'correlation interval (samples)');
ylabel(demoAxes,'Allan variance (unit^2)');
curveColors = [0.2 0.2 0.2; 0.1 0.45 0.8; 0.8 0.2 0.1];

if 2 == stage
	plot(demoAxes, sceneData.ListOfIntervals, sceneData.WhitePart, '--', 'Color', [0.5 0.7 0.5], 'LineWidth', 1.5, 'DisplayName', 'White noise alone');
	plot(demoAxes, sceneData.ListOfIntervals, sceneData.WalkPart, ':', 'Color', [0.7 0.5 0.2], 'LineWidth', 2, 'DisplayName', 'Random walk alone');
end
for ith_window = 1:min(stage-1, numel(sceneData.ListOfWindows))
	if 1 == ith_window
		curveName = 'Input';
	else
		curveName = sprintf('Output, M = %d', sceneData.ListOfWindows(ith_window));
	end
	plot(demoAxes, sceneData.ListOfIntervals, sceneData.EstimatedAVAR(:,ith_window), 'o-', 'Color', curveColors(ith_window,:), ...
		'LineWidth', 1.5, 'MarkerSize', 5, 'DisplayName', curveName);
end
if stage >= 5
	for ith_window = 1:numel(sceneData.ListOfWindows)
		calculatedLine = plot(demoAxes, sceneData.ListOfIntervals, sceneData.CalculatedAVAR(:,ith_window), 'k--', 'LineWidth', 1, 'DisplayName', 'Calculated');
		if ith_window > 1
			set(calculatedLine,'HandleVisibility','off'); % one legend entry for all three
		end
	end
end
if stage >= 2
	legend(demoAxes);
end
end % Ends fcn_INTERNAL_drawScene
