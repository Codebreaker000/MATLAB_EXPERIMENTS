clc;
clear;
close all;

% Specifications
Fs = 10000;       % Sampling frequency
Fc = 1000;        % Cutoff frequency
N = 20;           % Filter order

% FIR filters using different windows
b_hann = fir1(N, Fc/(Fs/2), 'low', hann(N+1));
b_blackman = fir1(N, Fc/(Fs/2), 'low', blackman(N+1));

% Frequency responses
[H_hann, f] = freqz(b_hann, 1, 1024, Fs);
[H_blackman, f1] = freqz(b_blackman, 1, 1024, Fs);

% Plot comparison
figure;

plot(f, 20*log10(abs(H_hann)), 'b', 'LineWidth', 1.5);
hold on;
plot(f1, 20*log10(abs(H_blackman)), 'r', 'LineWidth', 1.5);

grid on;
xlabel('Frequency (Hz)');
ylabel('Magnitude (dB)');
title('Comparison of Hann and Blackman Window FIR Filters');

legend('Hann Window', 'Blackman Window');
ylim([-100 5]);
