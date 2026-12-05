clc;
clear;
close all;

% IIR FILTER Design and Analysis

%% Filter Specifications

N = 4;
fc = 0.4;
Rp = 1;
Rs = 40;

%% Design Various IIR Filters

[b1,a1] = butter(N,fc);

[b2,a2] = cheby1(N,Rp,fc);

[b3,a3] = cheby2(N,Rs,fc);

[b4,a4] = ellip(N,Rp,Rs,fc);
%% Frequency Responses

[H1,w] = freqz(b1,a1,1024);

H2 = freqz(b2,a2,1024);

H3 = freqz(b3,a3,1024);

H4 = freqz(b4,a4,1024);
%% Figure 1 : Comparatve Filter Analysis

figure('Name','IIR Filter Comparison','NumberTitle','off');

%% Magnitude Response

subplot(3,1,1)

plot(w/pi,20*log10(abs(H1)+eps),'LineWidth',1.5);
hold on
plot(w/pi,20*log10(abs(H2)+eps),'LineWidth',1.5);
plot(w/pi,20*log10(abs(H3)+eps),'LineWidth',1.5);
plot(w/pi,20*log10(abs(H4)+eps),'LineWidth',1.5);

grid on
title('Magnitude Response Comparison')
xlabel('Normalized Frequency')
ylabel('Magnitude(dB)')

legend('Butterworth','Cheby-I','Cheby-II','Elliptic')

%% Phase Response

subplot (3,1,2)

plot(w/pi,unwrap(angle(H1)),'LineWidth',1.5)
hold on
plot(w/pi,unwrap(angle(H2)),'LineWidth',1.5)
plot(w/pi,unwrap(angle(H3)),'LineWidth',1.5)
plot(w/pi,unwrap(angle(41)),'LineWidth',1.5)

grid on
title('Phase Response Comparison')
xlabel('Normalized Frequency')
ylabel('Phase(rad)')

legend('Butterworth','Cheby-I','Cheby-II','Elliptic')

%% Group Delay Comparison

subplot (3,1,3)

[gd1,wg] = grpdelay(b1,a1,1024);
gd2 = grpdelay(b2,a2,1024);
gd3 = grpdelay(b3,a3,1024);
gd4 = grpdelay(b4,a4,1024);

plot(wg/pi,gd1,'LineWidth',1.5)
hold on
plot(wg/pi,gd2,'LineWidth',1.5)
plot(wg/pi,gd3,'LineWidth',1.5)
plot(wg/pi,gd4,'LineWidth',1.5)

grid on
title('Group Delay Comparison')
xlabel('Normalized Frequency')
ylabel('Delay(Samples)')
legend('Butterworth','Cheby-I', 'Cheby-II','Elliptic')

sgtitle('ComparisonofIIR FilterApproximations')

%% Figure 2 Pole Zero Analysis 

figure('Name','Pole-Zero Distribution', 'NumberTitle','off');

subplot(2,2,1)

zplane(b1,a1)

title('Butterworth')

subplot(2,2,2)

zplane(b2,a2)

title('ChebyshevType-I')

subplot(2,2,3)

zplane(b3,a3)

title('ChebyshevType-II')

subplot(2,2,4)

zplane(b4,a4)

title('Elliptic')

sgtitle('Pole-Zero Distribution of IIR Filters')

%% Stability Verification

disp('Buterworth Ploe Magnitude')
disp(abs(roots(a1)))

if all(abs(roots(a1)) < 1)
    disp('Butterworth Filter is Stable')
else
    disp('Butterworth Filter is Unstable')
end
%% ECG Filter Demonstration

Fs = 360;
t = 0:1/Fs:10;

ecg = sin(2*pi*1.2*t) + 0.4*sin(2*pi*2.4*t);

noise = 0.25*randn(size(ecg));

noisy_ecg = ecg + noise;

filtered_ecg = filter(b1,a1,noisy_ecg);


%% Figure 3 : ECG Denoising

figure ('Name','ECG Denoising using IIR Filter','NumberTitle','off');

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






