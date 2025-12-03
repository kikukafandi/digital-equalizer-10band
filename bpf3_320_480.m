N = 16; Fs = 44000;

F = [0 320 480 22000] / (Fs/2);
M = [0 1 1 0];

h_bpf3 = fir2(N, F, M);

figure; freqz(h_bpf3,1,1024,Fs);
title("BPF3 (320-480 Hz)");
h_bpf3;