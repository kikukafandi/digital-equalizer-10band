% BPF 1 (80-120 Hz)
N = 16; Fs = 44000;

F = [0 80 120 22000] / (Fs/2);
M = [0 1 1 0];

h_bpf1 = fir2(N, F, M);

figure; freqz(h_bpf1, 1, 1024, Fs);
title("BPF1 (80-120 Hz)");

h_bpf1;
