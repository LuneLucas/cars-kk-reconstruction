% Construct simulated CARS intensity and known background.
carsSignalDemo;

% The algorithm uses intensity and separately known background amplitude.
amplitude = sqrt(carsIntensity);

% In simulation, the total complex response gives a true-phase control.
% Use the same amplitude for both reconstructions.
exactPhase = angle(chiTotal);
fromExactPhase = amplitude .* sin(exactPhase);
exactError = fromExactPhase - ramanSignal;

n = numel(w);
% The real background contributes no imaginary part.
[recoveredRaman,phaseEstimate,eta,timeIndex] = recoverKK(amplitude,chiNr);
errorSignal = recoveredRaman - ramanSignal;
rmse = sqrt(mean(errorSignal.^2));
fprintf('True phase: maximum absolute error = %.3g\n', max(abs(exactError)));
fprintf('KK phase: RMSE over %d points = %.6f\n', n, rmse);

% Plot the magnitude of the complex time-domain function used by KK.
lightSpeed = 0.0299792458;  % cm per picosecond
timePs = timeIndex / (n * lightSpeed * (w(2) - w(1)));
timeFigure = figure('Color','white','Position',[100 100 820 390]);
negativeSide = timePs < 0;
semilogy(timePs(negativeSide),abs(eta(negativeSide)),'LineWidth',1.4);
hold on;
semilogy(timePs(~negativeSide),abs(eta(~negativeSide)),'LineWidth',1.4);
xline(0,'k--','HandleVisibility','off');
xlim([-1 2]);
xlabel('Time (ps)'); ylabel('|\eta(t)| (log scale)');
legend('Background (t < 0)','Total (t \geq 0)','Location','northeast');
title('Time-domain function used for phase recovery'); grid on;

reconstructionFigure = figure('Color','white','Position',[100 100 780 560]);
subplot(2,1,1);
plot(w, ramanSignal, 'k-', w, recoveredRaman, 'b--', 'LineWidth',1.25);
hold on;
% Plot markers around the peak centers to show the overlapping control.
markerIndex = find(min(abs(w - w0.'),[],1) <= 25 & mod(w,5) == 0);
plot(w(markerIndex), fromExactPhase(markerIndex), 'ko', 'MarkerSize',3);
xlim([w(1) w(end)]);
ylabel('Raman response');
title('Three-peak Raman recovery');
legend('Ideal', 'KK phase', 'True phase', 'Location','northeast'); grid on;
subplot(2,1,2);
plot(w, exactError, 'k--', w, errorSignal, 'b-', 'LineWidth',1.25);
xlim([w(1) w(end)]);
xlabel('Raman shift (cm^{-1})'); ylabel('Error');
title('Recovered minus ideal');
legend('True phase', 'KK phase', 'Location','southeast'); grid on;
