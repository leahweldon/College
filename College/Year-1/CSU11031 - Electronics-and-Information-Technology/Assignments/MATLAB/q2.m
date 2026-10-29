clear;
t = 0:0.01:1;
for k = 1:2:20
y = (4/pi) * (sin(2*pi*k*t)/k);
hold on;
plot (t, square(2*pi*t), 'r');
plot(t, y);
hold off;
axis ([0 1 -1.5 1.5])
title ({'Sine function overlapping in time'})
end