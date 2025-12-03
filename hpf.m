% HPF 15500 Hz
N = 16; Fs = 44000;

F = [0 15500 22000] / (Fs/2);
M = [0 0 1];

h_hpf = fir2(N, F, M);

figure; freqz(h_hpf, 1, 1024, Fs);
title("HPF 15500 Hz)");

h_hpf;