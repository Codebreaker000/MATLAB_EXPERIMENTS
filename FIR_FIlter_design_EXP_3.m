clc;
clear;
close all;


% FIR Filter design uisng Window Techniques

%% FIR Filter Specifications

N = 50; % Filter Order
fc = 0.4;  % Normalised Frequency

%% Builtin Fir Design (Hamming Window)

h_builtin = fir1(N,fc,hamming(N+1));

%% Different Window Based Techniques

h_rect = fir1(N,fc,rectwin(N+1));
h_hann = fir1(N,fc,hann(N+1));
h_hamm = fir1(N,fc,hamming(N+1));
h_black = fir1(N,fc,blackman(N+1));
%% Frequency Response

[H_rect,wf] = freqz(h_rect,1,1024);
H_hann = freqz(h_hann,1,1024);
H_hamm = freqz(h_hamm,1,1024);
H_black = freqz(h_black,1,1024);

%% Figure 1 : FIR Design Analysis

figure('Name','FIR FILTER DESIGN ANALYSIS','NumberTitle','off');

subplot(4,1,1)

stem(h_builtin,'filled')
grid on
title('Hamming FIR Coefficients')
xlabel('sample index')
ylabel('Amplitude')


subplot(4,1,2)
plot(wf/pi,20*log10(abs(H_rect)+eps),'LineWidth',1.5)
hold on
plot(wf/pi,20*log10(abs(H_hann)+eps),'LineWidth',1.5)
plot(wf/pi,20*log10(abs(H_hamm)+eps),'LineWidth',1.5)
plot(wf/pi,20*log10(abs(H_black)+eps),'LineWidth',1.5)

grid on
title('Window Comparison (Magnitude)')
xlabel('Normalized Frequency')
ylabel('Magnitude (dB scale)')
legend ('Rectangular','Hanning','Hamming','Blackman')

subplot(4,1,3)
plot(wf/pi,unwrap(angle(H_hamm)),'LineWidth',1.5)
grid on
title('Phase Response (Hamming window)')
xlabel('Normalized Frequency')
ylabel('Phase (rad)')

subplot(4,1,4)
[gd,wg] = grpdelay(h_hamm,1,1024);

plot(wg/pi,gd,'LineWidth',2)
grid on 
hold on
yline(N/2,'r--','Expected Delay = 25 Samples')

title('Group Delay of Hamming FIR Filter')
xlabel('Normalized Frequency')
ylabel('Delay (Samples)')
legend('Measured Group Delay','Theoretical Delay')

sgtitle('FIR Filter Design and Analysis')

%% ECG Denoising Demonstration

fs = 360;
t = 0:1/fs:10;
% Syntheic ECG Signal
ecg = sin(2*pi*1.2*t)+0.4*sin(2*pi*2.4*t);

% Add High Frequency Noise 

noise = 0.3*randn(size(ecg));

noisy_ecg = ecg + noise ;

%FIR Filtering

filtered_ecg = filter(h_hamm,1,noisy_ecg);

%% Figure 2 : ECG Denoising

figure ('Name','ECG Denoising using FIR Filter','NumberTitle','off');

subplot(3,1,1)

plot(t,ecg,'LineWidth',1.2)
grid on
title('ECG Signal')
xlabel('Time (s)')
ylabel('Ampltiude')

subplot(3,1,2)

plot(t,noisy_ecg,'LineWidth',1.2)
grid on 
title('Noisy ECG Signal')
xlabel('Time (s)')
ylabel('Ampltiude')

subplot (3,1,3)

plot(t,filtered_ecg,'LineWidth',1.2)
grid on
title('Filtered ECG Signal')
xlabel('Time (s)')
ylabel('Ampltiude')

sgtitle('Signal Denoising Using FIR Filter')








