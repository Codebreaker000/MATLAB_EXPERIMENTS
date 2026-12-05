clc;
clear;
close all;

% Specifications
Fs = 10000;       % Sampling frequency (Hz) 10khz
Fc = 1000;        % Cutoff frequency (Hz) 1khz
N = 10;           % Filter order

% Design FIR low-pass filter using Hann window
b = fir1(N, Fc/(Fs/2), 'low', hann(N+1));

% Display filter coefficients
disp('FIR filter coefficients:');
disp(b);

% Frequency response
freqz(b, 1, 1024, Fs);
title('FIR Low-Pass Filter using Hann Window');


