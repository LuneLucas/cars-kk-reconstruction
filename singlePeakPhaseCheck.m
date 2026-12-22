% Compare two phase sources using the same single-peak CARS intensity.
singleRamanPeak;  % Defines w, w0, chiR and the ideal curve ramanSignal.
chiNr = 30 * exp(-(w - 1600).^2 / (2 * 800000));
chiTotal = chiR + chiNr;
carsIntensity = abs(chiTotal).^2;
amplitude = sqrt(carsIntensity);

% Control: the simulation gives the exact phase of the total response.
exactPhase = angle(chiTotal);
fromExactPhase = amplitude .* sin(exactPhase);

% KK only uses the observed amplitude and the known, positive background.
[fromKkPhase,kkPhase] = recoverKK(amplitude,chiNr);

exactError = fromExactPhase - ramanSignal;
kkError = fromKkPhase - ramanSignal;
fprintf('Exact phase: maximum absolute error = %.3g\n',max(abs(exactError)));
fprintf('KK phase: full-range RMSE = %.6f\n',sqrt(mean(kkError.^2)));
[kkHeight,peakIndex] = max(fromKkPhase);
fprintf('Ideal height = %.4f; KK height = %.4f at %.0f cm^-1\n', ...
    max(ramanSignal),kkHeight,w(peakIndex));

phaseCheckFigure = figure('Color','white','Position',[100 100 900 350]);
subplot(1,2,1);
plot(w,ramanSignal,'k-',w,fromKkPhase,'b--','LineWidth',1.4);
hold on;
% Sparse markers let the overlapping ideal and exact-phase curves be seen.
markerIndex = find(abs(w-w0) <= 80 & mod(w-w0,8) == 0);
plot(w(markerIndex),fromExactPhase(markerIndex),'ko','MarkerSize',4);
xlim(w0 + [-80 80]); grid on;
xlabel('Raman shift (cm^{-1})'); ylabel('Raman response');
title('Single peak near 1000 cm^{-1}');
legend('Ideal','KK phase','Exact phase','Location','northeast');
subplot(1,2,2);
plot(w,exactError,'k--',w,kkError,'b-','LineWidth',1.3);
xlim([w(1) w(end)]); grid on;
xlabel('Raman shift (cm^{-1})'); ylabel('Error');
title('Recovered minus ideal');
legend('Exact phase','KK phase','Location','best');
