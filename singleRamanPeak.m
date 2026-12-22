% Simulate a single Raman peak using a complex Lorentzian response.
w = 200:3500;          % Raman shift (cm^-1)
w0 = 1000;             % Peak center (cm^-1)
gamma = 10;            % Half width at half maximum (cm^-1)
a = 200;               % Amplitude parameter; peak height is a/gamma

chiR = -a ./ (w - w0 + 1i * gamma);
ramanSignal = imag(chiR);

figure;
plot(w, ramanSignal);
xlabel('Raman shift (cm^{-1})');
ylabel('Raman response');
title('Single Raman peak');
grid on;
