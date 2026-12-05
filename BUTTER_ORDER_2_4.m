clc;
clear;
close all;

% Specifications
Fs = 10000;       % Sampling frequency (Hz)
Fc = 1000;        % Cutoff frequency (Hz)

% Normalize cutoff frequency
Wn = Fc/(Fs/2);
n1 =2;
n2 = 4;

% Design Butterworth filters
[b2, a2] = butter(n1, Wn, 'low');
[b4, a4] = butter(n2, Wn, 'low');

% Frequency responses
[H2, f] = freqz(b2, a2, 1024, Fs);
[H4, f1] = freqz(b4, a4, 1024, Fs);

% Plot magnitude responses
figure;

plot(f, 20*log10(abs(H2)), 'b', 'LineWidth', 1.5);
hold on;
plot(f1, 20*log10(abs(H4)), 'r', 'LineWidth', 1.5);

grid on;
xlabel('Frequency (Hz)');
ylabel('Magnitude (dB)');
title('Magnitude Response of Butterworth Filters');

legend('2nd Order', '4th Order');
ylim([-100 5]);
