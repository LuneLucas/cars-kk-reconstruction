[w,ramanSignal] = simulateCars(1);
figure;
plot(w, ramanSignal, 'LineWidth', 1.5);
xlabel('Raman shift (cm^{-1})');
ylabel('Raman response');
title('Simulated Raman spectrum');
grid on;
