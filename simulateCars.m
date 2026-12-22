function [w,ramanSignal,chiNr,chiTotal,w0,gamma] = simulateCars(step)
% Three complex Lorentzian peaks on a Raman-shift grid (cm^-1).
w = 200:step:3500;
w0 = [500, 1000, 1500];
gamma = [10, 15, 6];
a = [200, 450, 60];
chiR = zeros(size(w));
for k = 1:length(a)
    chiR = chiR - a(k) ./ (w - w0(k) + 1i * gamma(k));
end
ramanSignal = imag(chiR);
% Real, slowly varying Gaussian background amplitude.
chiNr = 30 * exp(-((w - 1600).^2) / (2 * 800000));
% Add the complex responses before squaring: their interference contributes to CARS intensity.
chiTotal = chiR + chiNr;
end
