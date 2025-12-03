% BPF 2 (160-240 Hz)
N = 16; Fs = 44000;

F = [0 160 240 22000] / (Fs/2);
M = [0 1 1 0];

h_bpf2 = fir2(N, F, M);

figure; freqz(h_bpf2, 1, 1024, Fs);
title("BPF2 (160-240 Hz)");

h_bpf2;
