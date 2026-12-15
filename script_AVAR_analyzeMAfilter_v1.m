%%%%%%%%%%%%%%%%%%%%%% script_AVAR_analyzeMAfilter.m %%%%%%%%%%%%%%%%%%%%%%
%% Purpose:
%   The purpose of this script is to analyze Moving Average filter using
%   Mean Squared Error and Allan Variance using two cases
%   I) Random walk input corrupted by White noise
%   II) Zero input corrupted by Random walk and White noise
%
% Author:  Satya Prasad
% Created: 2023/03/25

%% Prepare the workspace
clear all %#ok<CLALL>
close all
clc

%% Add path to dependencies and initialization
addpath('./Utilities')
addpath('./Utilities/AVAR_Library')
rng('default')

%% Define inputs and other parameters
number_of_iterations = 2;


% Noise parameters
power_spectral_density  = 100*0.0004; % [unit^2 s]
random_walk_coefficient = 0.02; % [unit/sqrt(s)]

% Initialize variables to store MSE and AVAR
calculated_MSE_IN2  = NaN(number_of_time_steps,p-1); % Zero input corrupted by random walk and white noise
calculated_AVAR_IN2 = NaN(p-1);

%%% Plot the results
default_color_map = jet(256);
%% MSE of MA filter with zero input corrupted by random walk & white noise
number_of_target_points = numel(target_points);
custom_color_map = default_color_map(1:floor(256/number_of_target_points):256,:);
legend_cell      = cell(number_of_target_points,1);
figure(05)
clf
width = 540; height = 400; right = 100; bottom = 100;
set(gcf, 'position', [right, bottom, width, height])
hold on
grid on
for i = 1:number_of_target_points
    plot(list_of_correlation_intervals,calculated_MSE_IN2(target_points(i),:)',...
         'Color',custom_color_map(i,:),'Linewidth',1.2)
    legend_cell{i} = ['$k = 0:$ ' num2str(target_points(i)-1)];
end
legend(legend_cell,'Location','best','Interpreter','latex','FontSize',13)
set(gca,'xtick',[1e0 1e2 1e4],'XScale','log','FontSize',13)
ylabel('Mean Squared Error $[Unit^2]$','Interpreter','latex','FontSize',18)
xlabel('Window Length $[Number \: of \: Samples]$','Interpreter','latex','FontSize',18)
ylim([0 5])

%% AVAR of MA filter with zero input corrupted by random walk & white noise
custom_color_map = default_color_map(1:floor(256/(p-1)):256,:);
legend_cell      = cell(p-1,1);
figure(06)
clf
width = 540; height = 448; right = 100; bottom = 100;
axis_position = [0.1325, 70.515/height, 0.7725, 307.32/height];
set(gcf, 'position', [right, bottom, width, height])
hold on
grid on
for i = 1:p-1
    plot(list_of_correlation_intervals,calculated_AVAR_IN2(:,i),...
         'Color',custom_color_map(i,:),'Linewidth',1.2)
    legend_cell{i} = ['$M =$ ' num2str(list_of_correlation_intervals(i))];
end % NOTE: END FOR loop 'p-1'
legend(legend_cell,'NumColumns',3,'Location','best','Interpreter','latex','FontSize',13)
set(gca,'Position',axis_position,'xtick',[1e0 1e2 1e4],'XScale','log','YScale','log','FontSize',13)
ylabel('Allan Variance $[Unit^2]$','Interpreter','latex','FontSize',18)
xlabel('Correlation Interval $[Number \: of \: Samples]$','Interpreter','latex','FontSize',18)
ylim([1e-10 10^0.5])
ax1 = gca;
axes('Position',axis_position,'XAxisLocation','top',...
     'xLim',ax1.XLim*sampling_interval,'XScale','log','ytick',[],...
     'xtick',[1e-1 1e1 1e3],'Color','none','Fontsize',13,'Box','off');
ax2 = gca;
xlabel(ax2,'Correlation Time $[s]$','Interpreter','latex','FontSize',18)

%%  Area under AVAR of error in MA filter with zero input corrupted by random walk & white noise
figure(07)
clf
width = 540; height = 400; right = 100; bottom = 100;
set(gcf, 'position', [right, bottom, width, height])
hold on
grid on
plot(list_of_correlation_intervals,...
     sum(0.5*(calculated_AVAR_IN2(1:end-1,:)+calculated_AVAR_IN2(2:end,:)),1)','g','Linewidth',1.2)
set(gca,'xtick',[1e0 1e2 1e4],'XScale','log','FontSize',13)
ylabel('Area of AVAR $[Unit^2]$','Interpreter','latex','FontSize',18)
xlabel('Window Length $[Number \: of \: Samples]$','Interpreter','latex','FontSize',18)
ylim([0 4])

figure(9071)
clf
width = 540; height = 400; right = 100; bottom = 100;
set(gcf, 'position', [right, bottom, width, height])
hold on
grid on
xline(1,'b','Linewidth',2.4)
xline(64,'r','Linewidth',2.4)
xline(32768,'c','Linewidth',2.4)
plot(list_of_correlation_intervals,...
     sum(0.5*(calculated_AVAR_IN2(1:end-1,:)+calculated_AVAR_IN2(2:end,:)),1)','g','Linewidth',1.2)
legend('$M=1$','$M=64$','$M=32768$','Interpreter','latex','FontSize',13)
set(gca,'xtick',[1e0 1e2 1e4],'XScale','log','FontSize',13)
ylabel('Area of AVAR $[Unit^2]$','Interpreter','latex','FontSize',18)
xlabel('Window Length $[Number \: of \: Samples]$','Interpreter','latex','FontSize',18)
ylim([0 4])

rng('default')
time_vector  = sampling_interval*(0:number_of_time_steps-1)';
white_noise  = fcn_AVAR_generateWhiteNoise(power_spectral_density,...
               sampling_frequency,number_of_time_steps+32767); % White noise
random_walk  = fcn_AVAR_generateRandomWalk(random_walk_coefficient,...
               sampling_frequency,number_of_time_steps+32767); % Random walk
random_walk  = random_walk - random_walk(32768);
input_signal = random_walk + white_noise;
figure(9072)
clf
width = 540; height = 400; right = 100; bottom = 100;
set(gcf, 'position', [right, bottom, width, height])
hold on
grid on
yline(0,'Color',[0.7 0.7 0.7],'Linewidth',4)
moving_average = filter(ones(1,1)/1,1,input_signal);
moving_average = moving_average(end-number_of_time_steps+1:end);
plot(time_vector,moving_average,'b','Linewidth',1);%,'Markersize',8)
moving_average = filter(ones(1,64)/64,1,input_signal);
moving_average = moving_average(end-number_of_time_steps+1:end);
plot(time_vector,moving_average,'r','Linewidth',1.2)
moving_average = filter(ones(1,32768)/32768,1,input_signal);
moving_average = moving_average(end-number_of_time_steps+1:end);
plot(time_vector,moving_average,'c','Linewidth',1.2)
legend('Reference Input','$M=1$','$M=64$','$M=32768$','NumColumns',2,...
       'Interpreter','latex','FontSize',13)
set(gca,'FontSize',13)
ylabel('Amplitude $[Unit]$','Interpreter','latex','FontSize',18)
xlabel('Time $[s]$','Interpreter','latex','FontSize',18)
xlim([0 100])

%% Plot AVAR of MA output for different lengths
custom_color_map = [1 0 1; default_color_map(1:floor(256/(p-4)):256,:)];
legend_cell      = cell(p-3,1);
figure(08)
clf
width = 540; height = 448; right = 100; bottom = 100;
axis_position = [0.1325, 70.515/height, 0.7725, 307.32/height];
set(gcf, 'position', [right, bottom, width, height])
hold on
grid on
for i=1:p-3
    plot(list_of_correlation_intervals,calculated_AVAR_IN2(:,i),...
         'Color',custom_color_map(i,:),'Linewidth',1.2)
    if i==1
        legend_cell{i} = 'Input';
    else
        legend_cell{i} = ['Out: $M =$ ' num2str(list_of_correlation_intervals(i))];
    end
end % NOTE: END FOR loop 'p-3'
legend(legend_cell,'NumColumns',3,'Location','best','Interpreter','latex','FontSize',10)
set(gca,'Position',axis_position,'xtick',[1e0 1e2 1e4],'XScale','log','YScale','log','FontSize',13)
ylabel('Allan Variance $[Unit^2]$','Interpreter','latex','FontSize',18)
xlabel('Correlation Interval $[Number \: of \: Samples]$','Interpreter','latex','FontSize',18)
ylim([1e-10 10^0.5])
ax1 = gca;
axes('Position',axis_position,'XAxisLocation','top',...
     'xLim',ax1.XLim*sampling_interval,'XScale','log','ytick',[],...
     'xtick',[1e-1 1e1 1e3],'Color','none','Fontsize',13,'Box','off');
ax2 = gca;
xlabel(ax2,'Correlation Time $[s]$','Interpreter','latex','FontSize',18)
