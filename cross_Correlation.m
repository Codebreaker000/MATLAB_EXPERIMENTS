clc;
clear;
close all;


x = [1 3 9 5 7 3];

y = [2 1 1 1];

[r,lags] = xcorr(x,y);

subplot(3,1,1);
stem(x,"filled");
grid on;
title("Input signal")

subplot(3,1,2);
stem(y,"filled");
grid on;
title("Second Input signal")

subplot(3,1,3);
stem(lags,r,"filled");

grid on;

title("Cross Correlation");

