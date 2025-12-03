% BPF 8 (10240-15360 Hz)
N = 16; Fs = 44000;

F = [0 10240 15360 22000] / (Fs/2);
M = [0 1 1 0];

h_bpf8 = fir2(N, F, M);

figure; freqz(h_bpf8, 1, 1024, Fs);
title("BPF8 (10240-15360 Hz)");

h_bpf8
