% LPF 50 Hz
N = 16;
Fs = 44000;

F = [0 50 1000 22000] / (Fs/2);
M = [1 1 0 0];

h_lpf = fir2(N, F, M);

figure; freqz(h_lpf, 1, 1024, Fs);
title("LPF 50 Hz");

h_lpf;
