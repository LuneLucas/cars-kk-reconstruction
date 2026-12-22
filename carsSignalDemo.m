[w,ramanSignal,chiNr,chiTotal,w0,gamma] = simulateCars(1);
carsIntensity = abs(chiTotal).^2;
backgroundIntensity = abs(chiNr).^2;

figure;
subplot(3,1,1);
plot(w, ramanSignal); ylabel('Raman response');
title('Ideal Raman spectrum'); grid on;
subplot(3,1,2);
plot(w, chiNr); ylabel('Amplitude');
title('Nonresonant background amplitude'); grid on;
subplot(3,1,3);
plot(w, carsIntensity, w, backgroundIntensity, '--');
xlabel('Raman shift (cm^{-1})'); ylabel('Intensity');
title('Simulated CARS intensity');
legend('CARS', 'Background intensity'); grid on;
