function [raman,phase,eta,timeIndex] = recoverKK(amplitude,background,padFactor)
% Inputs are row vectors. An empty background tests zero negative times.
if nargin < 3, padFactor = 0; end
n = numel(amplitude);
p = n * padFactor;
m = n + 2*p;
timeIndex = (0:m-1) - floor(m/2);
totalTime = toTime(amplitude,p);
if isempty(background)
    eta = zeros(1,m);
else
    eta = toTime(background,p);
end
% Keep the background at negative times and the total from zero onward.
eta(timeIndex >= 0) = totalTime(timeIndex >= 0);
phase = -2 * imag(fft(ifftshift(eta)));
phase = phase(p+1:p+n);
raman = amplitude .* sin(phase);
end

function t = toTime(x,p)
% Extend by repeating endpoints, then transform the log-amplitude.
v = log(x);
v = [repmat(v(1),1,p), v, repmat(v(end),1,p)];
t = fftshift(ifft(v));
end
