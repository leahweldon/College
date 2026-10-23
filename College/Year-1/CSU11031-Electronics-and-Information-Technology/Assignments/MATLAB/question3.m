
n = 500; % change based on the number of sine waves
frequency = 1:1:2*n; % the frequency domain
AMP = (4/pi)./(1:2:2*n); % the amplitude of the sine wave
even = zeros(size(AMP).*[1,2]);
even(1:2:end) = AMP;

stem(frequency,even) % plotting of the graph