
clc;
clear;
close all;

%% Signal generation 

N = 128;
n = 0:N-1;

% Mutli tone signal for better visualization 

x = 2*sin(2*pi*20*n/N) + 3*sin(2*pi*30*n/N)+ 2*cos(2*pi*40*n/N);

%% FFT Computation 

X_fft = fft(x);

%% Manual DFT Compuatation

X_dft = zeros(1,N);

for k = 0:N-1
    for m = 0:N-1

        X_dft(k+1) = X_dft(k+1)+x(m+1)*exp(-1j*2*pi*k*m/N);
    end
end

%% Manual IDFT

xr = zeros(1,N);

for nn = 0:N-1
    for k = 0:N-1

        xr(nn+1) = xr(nn+1)+X_fft(k+1)*exp(1j*2*pi*k*nn/N);
    end

    xr (nn+1) = xr(nn+1)/N;
end

%% Figure 1 : Signal and Specturm Analysis

figure;
subplot(3,2,1);
plot(n,x,"LineWidth",1.5);
grid on;
title ('Input signal')
xlabel ("Sample Index (n)")
ylabel ("Amplitude")


subplot (3,2,2)
stem(0:N-1,abs(X_fft),"filled")
grid on;
title ('FFT Magnitude Spectrum')
xlabel ("Frequency Bin (k)")
ylabel ("|X(k)|")

subplot (3,2,3)
stem(0:N-1,abs(X_fft),"filled")
grid on;
title ('FFT Phase Spectrum')
xlabel ("Frequency Bin (k)")
ylabel ("Phase (rad)")

subplot (3,2,4)
stem(0:N-1,abs(X_dft),"filled")
grid on;
title ('Manual DFT Magnitude Spectrum')
xlabel ("Frequency Bin (k)")
ylabel ("|X(k)|")

subplot (3,2,5)
stem(n,real(xr),"LineWidth",1.5)
grid on;
title ('Reconstructed Signal using IDFT')
xlabel (" Sample index (n)")
ylabel ("Amplitude")

subplot (3,2,6)
stem(0:N-1,abs(X_fft-X_dft),"LineWidth",1.5)
grid on;
title ('FFT-DFT Magnitude Error')
xlabel ("Frequency Bin (k)")
ylabel ("Error Magnitude")

sgtitle('Frequency Domain analysis Using DFT and FFT')

%% DFT vs FFT Timing Comparison

Nlist = [64 128 256 512 1024];

for i = 1:length(Nlist)
    Np = Nlist(i);
    x1 = randn(1,Np);

    tic

    X = zeros(1,Np);
    for k = 0:Np-1
        for nn = 0:Np-1
            X(k+1) = X(k+1) + x1(nn+1)*exp(-1j*2*pi*k*nn/Np);
        end
    end

    t_dft(i) = toc;

    %% FFT timing 

    tic
    fft(x1);
    t_fft(i) = toc;

end
figure;
subplot(2,1,1);
plot(Nlist,t_dft,'-o',"LineWidth",2)
hold on
plot(Nlist,t_fft,'-s',"LineWidth",2)
grid on;
title ('Execution Time Comparison')
xlabel ("Transform Length (N)")
ylabel ("Time (Seconds)")
legend ('DFT','FFT','Location','northwest')

subplot(2,1,2);
semilogy(Nlist,t_dft,'-o',"LineWidth",2)
hold on
semilogy(Nlist,t_fft,'-s',"LineWidth",2)
grid on;
title ('Execution Time Comparison')
xlabel ("Transform Length (N)")
ylabel ("Time (Seconds)")
legend ('DFT','FFT','Location','northwest')

sgtitle ('Computational Complexity Comparison')




