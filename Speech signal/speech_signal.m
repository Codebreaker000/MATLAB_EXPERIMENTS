clc;
clear;
close all;

% SpeechSignalAnalysisandFeatureExtraction

%%LoadSpeechSignal

[x,Fs]=audioread('speech.wav');

if size(x,2) > 1
    x =mean(x,2); %Convertstereotomono
end

t =(0:length(x)-1)/Fs;

%%Parameters

L =256; %Framelength
hop=128; %Frameshift

%%Short-TimeEnergy

numFrames = floor((length(x)-L)/hop);
STE = zeros(1,numFrames);

for k=1:numFrames
    idx = (k-1)*hop + 1;
    frame = x(idx:idx+L-1);
    STE(k) = sum(frame.^2);
end

%% Zero Crossing Rate
ZCR = zeros(1,numFrames);

for k = 1:numFrames
    idx = (k-1)*hop + 1;
    frame = x(idx:idx+L-1);
    ZCR(k) = sum(abs(diff(sign(frame)))) /(2*L);
end

%% Pitch Estimation Using Autocorrelation

segment = x(1:min(2000,length(x)));

[R,lags] = xcorr(segment);

mid = ceil(length(R)/2);

Rpos = R(mid:end);

lag_axis = 0:length(Rpos)-1;

minLag = round(Fs/400);

maxLag = round(Fs/80);

% 400 Hz
% 80 Hz
searchRegion = Rpos(minLag:maxLag);

[~,idx] = max(searchRegion);

pitchLag = idx + minLag- 1;

pitchFreq = Fs/pitchLag;

%% LPC Formant Analysis

order=12;

a =lpc(segment,order);

[H,f]=freqz(1,a,1024,Fs);


%% Speech Enhancement Using FIR LPF

b =fir1(60,0.4);

enhanced=filter(b,1,x);

%% Figure1:TimeDomainFeatures

subplot(3,2,1)
plot(t,x,'LineWidth',1)
grid on
title('SpeechSignal')
xlabel('Time(s)')
ylabel('Amplitude')

subplot(3,2,2)
plot(STE,'LineWidth',1.5)
grid on
title('Short-TimeEnergy')
xlabel('FrameNumber')
ylabel('Energy')

subplot(3,2,3)
plot(ZCR,'LineWidth',1.5)
grid on
title('Zero Crossing Rate')
xlabel('FrameNumber')
ylabel('ZCR')

subplot(3,2,4)
plot(lag_axis/Fs,Rpos,'LineWidth',1.2)

grid on

title(['Autocorrelation (pitch = ', num2str(pitchFreq,'%.1f'),'Hz)'])

xlabel('Lag(s)')
ylabel('Correlation')

subplot(3,2,5)
plot(f,20*log10(abs(H)+eps),'LineWidth',1.5)

grid on

title('LPCSpectrum(Formants)')
xlabel('Frequency(Hz)')
ylabel('Magnitude(dB)')

subplot(3,2,6)
plot(t,x,'b')
hold on
plot(t,enhanced,'r')

grid on
title('Speech Enhancement')
xlabel('Time(s)')
ylabel('Amplitude')
legend('Original','Filtered')

sgtitle('Speech Feature Extraction')

%% Figure2: Spectrogram

figure('Name','Speech Spectrogram','NumberTitle','off');
spectrogram(x,hamming(256),128,512,Fs,'yaxis');
title('Speech Spectrogram')

%% Figure3: Manual STFT Visualization

S =[];
for k=1:hop:length(x)-L
    frame=x(k:k+L-1);
    frame=frame.*hamming(L);
    X = fft(frame,512);
    S = [S abs(X(1:256))];
end

figure('Name','STFT Magnitude', 'NumberTitle','off');
imagesc(20*log10(S+eps));

axis xy
colorbar

title('STFT Magnitude Representation')
xlabel('Frame Number')
ylabel('Frequency Bin')

%% Display Results

disp(['Estimated Pitch Frequency = ', num2str(pitchFreq),' Hz']);
disp(['Sampling Frequency = ',  num2str(Fs),'Hz']);






