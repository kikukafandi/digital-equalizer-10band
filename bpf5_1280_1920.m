% BPF 5 (1280-1920 Hz)
N = 16; Fs = 44000;

F = [0 1280 1920 22000] / (Fs/2);
M = [0 1 1 0];

h_bpf5 = fir2(N, F, M);

figure; freqz(h_bpf5, 1, 1024, Fs);
title("BPF5 (1280-1920 Hz)");

h_bpf5;
