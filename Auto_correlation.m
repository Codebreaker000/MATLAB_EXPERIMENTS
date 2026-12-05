clc;
clear;
close all;


x = [1 3 9 5 2 3];

[r,lags] = xcorr(x);

subplot(2,1,1);
stem(x,"filled");
grid on;
title("Input signal")

subplot(2,1,2);
stem(lags,r,"filled");

grid on;

title("Auto Correlation");

