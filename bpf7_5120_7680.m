% BPF 7 (5120-7680 Hz)
N = 16; Fs = 44000;

F = [0 5120 7680 22000] / (Fs/2);
M = [0 1 1 0];

h_bpf7 = fir2(N, F, M);

figure; freqz(h_bpf7, 1, 1024, Fs);
title("BPF7 (5120-7680 Hz)");

h_bpf7;
