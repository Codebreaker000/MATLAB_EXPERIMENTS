clc;
clear;
close all;

x = [1 3 9 5];
h = [1 2 6 5];

X = fft(x);
H = fft(h);

Y=X.*H;

y = ifft(Y);

subplot(3,1,1);

stem(x,"filled");
grid on;
title('Input Signal');

subplot(3,1,2);
stem(h,"filled");
grid on;
title('Impulse Response');


subplot(3,1,3);
stem(real(y),'filled');
grid on;
title('circular convolution');
