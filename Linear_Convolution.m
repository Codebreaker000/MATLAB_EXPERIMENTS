clc;
clear;
close all;

x = [1 2 3 5];
h = [1 3 4 5];

y = conv(x,h);

subplot(3,1,1);
stem(x,"filled");
grid on;
title('Input Signal');

subplot(3,1,2);
stem(h,"filled");
grid on;
title('Impulse Response');

subplot(3,1,3);
stem(y,'filled');

grid on;
title("Linear Convolution");
xlabel('n');
ylabel('Amplitude');