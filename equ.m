% ============================================================
% IMPLEMENTASI EQUALIZER 10 BAND KE AUDIO
% ============================================================

% --- Load Audio ---
[x, Fs_audio] = audioread("test_lagu.wav");
x = x(:,1);  % gunakan 1 channel kalau stereo

% Pastikan sample rate cocok
if Fs_audio ~= 44000
    error("Sample rate harus 44.000 Hz sesuai spesifikasi!");
end

disp("Audio berhasil dimuat.");

% ------------------------------------------------------------
% GAIN untuk masing-masing band (A-J)
% Bisa kamu atur sesuka hati
% ------------------------------------------------------------
A = 1.0;   % LPF
B = 1.0;   % BPF1
C = 1.0;   % BPF2
D = 1.0;   % BPF3
E = 1.0;   % BPF4
F = 1.0;   % BPF5
G = 1.0;   % BPF6
H = 1.0;   % BPF7
I = 1.0;   % BPF8
J = 1.0;   % HPF

% ------------------------------------------------------------
% PROSES FILTERING (konvolusi)
% ------------------------------------------------------------
yA = A * filter(h_lpf, 1, x);
yB = B * filter(h_bpf1, 1, x);
yC = C * filter(h_bpf2, 1, x);
yD = D * filter(h_bpf3, 1, x);
yE = E * filter(h_bpf4, 1, x);
yF = F * filter(h_bpf5, 1, x);
yG = G * filter(h_bpf6, 1, x);
yH = H * filter(h_bpf7, 1, x);
yI = I * filter(h_bpf8, 1, x);
yJ = J * filter(h_hpf, 1, x);

% ------------------------------------------------------------
% OUTPUT FINAL = penjumlahan semua band
% ------------------------------------------------------------
y_final = yA + yB + yC + yD + yE + yF + yG + yH + yI + yJ;

% Normalisasi agar tidak clipping
y_final = y_final / max(abs(y_final));

% ------------------------------------------------------------
% PLAY AUDIO
% ------------------------------------------------------------
disp("Memutar audio yang sudah di-equalize...");
sound(y_final, Fs_audio);

% ------------------------------------------------------------
% SAVE OUTPUT
% ------------------------------------------------------------
audiowrite("hasil_equalizer.wav", y_final, Fs_audio);
disp("File tersimpan: hasil_equalizer.wav");

% ============================================================
disp("=== Equalizer selesai diterapkan ke audio ===");
