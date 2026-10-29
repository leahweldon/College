clear;
t = 0:0.0001:1;
count = 1;
for k = [1,3,5,10,50,500]
    sum = zeros(1, length(t));
for i = 1:2:k*2
    sum = sum + (sin(2*pi*i*t)/i);
end
subplot(3, 2, count)
y = square(2*pi*t);
plot(t, sum*(4/pi), 'b');
hold on;
plot(t, y, 'r');
hold off;
count = count +1;
axis ([0 1 -2 2]);
title(['Approximation with ', num2str(k), ' sine functions'])
end