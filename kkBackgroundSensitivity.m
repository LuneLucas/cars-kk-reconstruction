function results = kkBackgroundSensitivity()
[w,ramanSignal,chiNr,chiTotal,w0,gamma] = simulateCars(1);
amplitude = sqrt(abs(chiTotal).^2);

% Only the reconstruction background changes. The simulated signal stays fixed.
position = 2 * (w - w(1)) / (w(end) - w(1)) - 1;
tiltedBackground = chiNr .* (1 + 0.10 * position);
backgrounds = {chiNr, 1.10 * chiNr, tiltedBackground, []};
caseName = ["Exact background"; "Uniform +10%"; "Tilt: -10% to +10%"; "Negative-time side set to zero"];

recovered = zeros(numel(backgrounds),numel(w));
for k = 1:numel(backgrounds)
    recovered(k,:) = recoverKK(amplitude,backgrounds{k});
end

% Use the same peak-search window as kkErrorAnalysis: five half-widths.
peakWindow = abs(w - w0(3)) <= 5 * gamma(3);
peakShift = w(peakWindow);
idealHeight = max(ramanSignal(peakWindow));
[peakHeight,peakIndex] = max(recovered(:,peakWindow),[],2);
peakPosition = reshape(peakShift(peakIndex),[],1);
heightErrorPercent = 100 * (peakHeight - idealHeight) / idealHeight;
rmse = sqrt(mean((recovered - ramanSignal).^2,2));
results = table(caseName, rmse, peakPosition, peakHeight, heightErrorPercent, ...
    'VariableNames',{'Background','RMSE','PeakPosition','PeakHeight','HeightErrorPercent'});
disp(results);
fprintf('Max difference between exact and uniformly scaled cases: %.3g\n', ...
    max(abs(recovered(1,:) - recovered(2,:))));

backgroundFigure = figure('Color','white','Position',[100 100 780 440]);
theme(backgroundFigure,'light');
plot(w,ramanSignal,'k-','LineWidth',1.5);
hold on;
plot(w,recovered(1,:),'-','Color',[0.18 0.38 0.65],'LineWidth',1.5);
plot(w,recovered(3,:),'--','Color',[0.22 0.46 0.32],'LineWidth',1.5);
plot(w,recovered(4,:),'-.','Color',[0.68 0.27 0.20],'LineWidth',1.5);
% Sparse markers distinguish the uniform case from the overlapping exact case.
marker = peakWindow & mod(w-w0(3),4) == 0;
plot(w(marker),recovered(2,marker),'o','Color',[0.54 0.31 0.13],'MarkerSize',4);
xlim(w0(3) + [-5 5] * gamma(3));
xlabel('Raman shift (cm^{-1})'); ylabel('Raman response');
title('Background sensitivity near 1500 cm^{-1}');
legend('Ideal','Exact background','Tilt: -10% to +10%','Negative-time side set to zero', ...
    'Uniform +10%','Location','northeast');
grid on;
end
