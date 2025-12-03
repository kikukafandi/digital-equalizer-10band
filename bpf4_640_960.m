N = 16; Fs = 44000;

F = [0 640 960 22000] / (Fs/2);
M = [0 1 1 0];

h_bpf4 = fir2(N, F, M);

figure; freqz(h_bpf4,1,1024,Fs);
title("BPF4 (640-960 Hz)");
h_bpf4;