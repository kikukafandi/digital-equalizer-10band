% BPF 6 (2560-3840 Hz)
N = 16; Fs = 44000;

F = [0 2560 3840 22000] / (Fs/2);
M = [0 1 1 0];

h_bpf6 = fir2(N, F, M);

figure; freqz(h_bpf6, 1, 1024, Fs);
title("BPF6 (2560-3840 Hz)");

h_bpf6;