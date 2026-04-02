clear all
close all
clc

set(groot, ...
    'defaultAxesFontSize', 20, ...
    'defaultTextFontSize', 20, ...
    'defaultLineLineWidth', 1.3, ...
    'defaultAxesLineWidth', 0.8, ...
    'defaultTextInterpreter', 'latex', ...
    'defaultAxesTickLabelInterpreter', 'latex', ...
    'defaultLegendInterpreter', 'latex');

s = tf('s');
G = 0.05/(s^2+0.1*s+0.01)*exp(-2*s);


%% control surface
fis = readfis('fuzzy_PID_non_lin.fis');
figure(14)
gensurf(fis)

%% simulation
t = 500;
sim('fuzzy_PID.slx',t);

%% simulation results
figure(1), plot(t_out,y_zn); xlabel('$t\,[\mathrm{s}]$'); ylabel('$y$'); hold on; grid on;
% initial
figure(2), plot(t_out,y_ref_1); xlabel('$t\,[\mathrm{s}]$'); ylabel('$y$'); hold on; grid on; 
figure(3), plot(t_out,u_ref_1); xlabel('$t\,[\mathrm{s}]$'); ylabel('$u$');  hold on; grid on;
figure(4), plot(t_out,e_ref_1); hold on; plot(t_out,ed_ref_1); xlabel('$t\,[\mathrm{s}]$'); ylabel('$e|e_d$');  legend('$e$','$e_d$'); hold on; grid on;
% manual-tuned
figure(5), plot(t_out,y_ref_2); xlabel('$t\,[\mathrm{s}]$'); ylabel('$y$'); hold on; grid on;
figure(6), plot(t_out,u_ref_2); xlabel('$t\,[\mathrm{s}]$'); ylabel('$u$');  hold on; grid on;
figure(7), plot(t_out,e_ref_2); hold on; plot(t_out,ed_ref_2); xlabel('$t\,[\mathrm{s}]$'); ylabel('$e|e_d$');  legend('$e$','$e_d$'); hold on; grid on;
% initial
figure(8), plot(t_out,y_dist_1); xlabel('$t\,[\mathrm{s}]$'); ylabel('$y$'); hold on; grid on;
figure(9), plot(t_out,u_dist_1); xlabel('$t\,[\mathrm{s}]$'); ylabel('$u$');  hold on; grid on;
figure(10), plot(t_out,e_dist_1); hold on; plot(t_out,ed_dist_1); xlabel('$t\,[\mathrm{s}]$'); ylabel('$e|e_d$');  legend('$e$','$e_d$'); hold on; grid on;
% manual-tuned
figure(11), plot(t_out,y_dist_2); xlabel('$t\,[\mathrm{s}]$'); ylabel('$y$'); hold on; grid on;
figure(12), plot(t_out,u_dist_2); xlabel('$t\,[\mathrm{s}]$'); ylabel('$u$');  hold on; grid on;
figure(13), plot(t_out,e_dist_2); hold on; plot(t_out,ed_dist_2); xlabel('$t\,[\mathrm{s}]$'); ylabel('$e|e_d$');  legend('$e$','$e_d$'); hold on; grid on;

%%  figures export

exportFolder = 'figures';
if ~exist(exportFolder, 'dir')
    mkdir(exportFolder);
end

figHandles = findall(0,'Type','figure');

for k = 1:length(figHandles)
    fig = figHandles(k);

    leg = findobj(fig,'Type','Legend');
    if ~isempty(leg)
        leg.Interpreter = 'latex';
        leg.AutoUpdate = 'off';

        leg.Position(3) = leg.Position(3) * 1.2;

        ax = findobj(fig,'Type','Axes');
        axRight = ax(1).Position(1) + ax(1).Position(3);  
        legRight = leg.Position(1) + leg.Position(3); 
        if legRight > axRight
            leg.Position(1) = leg.Position(1) - (legRight - axRight + 0.01);
        end
    end

    drawnow; 

    figName = ['figure_' num2str(fig.Number)];
    exportgraphics(fig, fullfile(exportFolder, [figName '.pdf']), 'ContentType','vector');
    exportgraphics(fig, fullfile(exportFolder, [figName '.png']), 'Resolution', 300);
    close(fig);
end

