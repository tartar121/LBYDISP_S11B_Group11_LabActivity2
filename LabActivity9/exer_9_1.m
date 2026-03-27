% Condition: Type I FIR (M should be even)
clc; clear; close all;
% --- Filter Specifications ---
fc = 3400;          % Cutoff frequency (Hz)
Fs = 12000;         % Sampling frequency (Hz)
Tb = 800;           % Transition bandwidth (Hz)
% --- Normalized Frequencies ---

fc_norm     = fc / Fs;                  % = 3400/12000 = 0.2833 cycles/sample
omega_c     = 2 * pi * fc_norm;         % Cutoff in radians/sample
delta_omega = 2 * pi * (Tb / Fs);       
% --- Filter Order ---
% Hamming: delta_omega = 6.6*pi / M  =>  M = 6.6*pi / delta_omega
M_raw = ceil(6.6 * pi / delta_omega);

if mod(M_raw, 2) ~= 0
   M = M_raw + 1;
else
   M = M_raw;
end
L = M + 1;      % L must be ODD for Type I
fprintf('=== Filter Order ===\n');
fprintf('M_raw = %d\n',   M_raw);
fprintf('M     = %d  \n', M);
fprintf('L     = %d  \n\n', L);
assert(mod(M, 2) == 0, 'ERROR: M must be even for Type I FIR!');
assert(mod(L, 2) == 1, 'ERROR: L must be odd for Type I FIR!');
fprintf('Type I FIR verified: M=%d (even), L=%d (odd)\n\n', M, L);

% --- Ideal Lowpass Impulse Response hD(n) ---
% hD(n) = 2*fc_norm * sin(n*omega_c) / (n*omega_c),  n ~= 0
% Speical Case: hD(0) = 2*fc_norm
% n centered at 0: n = idx - 1 - M/2  =>  n = -M/2 ... 0 ... +M/2
hD = zeros(1, L);
for idx = 1 : L
   n = idx - 1 - (M/2);       % Centered index
   if n == 0
       hD(idx) = 2 * fc_norm;
   else
       hD(idx) = 2 * fc_norm * sin(n * omega_c) / (n * omega_c);
   end
end
% --- Hamming Window w(n) ---
% w(n) = 0.54 - 0.46*cos(2*pi*n/M),  n = 0 to M
w = zeros(1, L);
for idx = 1 : L
   n      = idx - 1;                          
   w(idx) = 0.54 - 0.46 * cos(2 * pi * n / M);
end
% --- Windowed FIR Coefficients h(n) = w(n) * hD(n) ---
h = zeros(1, L);
for idx = 1 : L
   h(idx) = w(idx) * hD(idx);
end
% --- Frequency Response ---
NFFT = 1024;
[H, f_hz]   = freqz(h, 1, NFFT, Fs);
f_norm      = f_hz / (Fs/2);                    % Normalize to 0-1 (x*pi rad/sample)
H_mag_dB    = 20 * log10(abs(H) + eps);         % Magnitude in dB
H_phase_deg = unwrap(angle(H)) * (180/pi);      % phase in degrees

% --- Verify Specifications ---
% TRUE flat passband ends at fc - Tb/2 (before transition band starts)
passband_idx = f_hz <= (fc - Tb/2);        % = f_hz <= 3000 Hz
stopband_idx = f_hz >= (fc + Tb/2);        % = f_hz >= 3800 Hz

% Passband ripple: worst drop from 0 dB in flat passband region
Ap_actual = -min(H_mag_dB(passband_idx));

% Stopband attenuation: minimum suppression in stopband
As_actual = -max(H_mag_dB(stopband_idx));

fprintf('Passband Ripple  Ap  = %.4f dB  (required <= 0.086 dB) -- %s\n',Ap_actual, string(Ap_actual <= 0.086));
fprintf('Stopband Atten   As  = %.2f dB  (required >= 50 dB)    -- %s\n',As_actual, string(As_actual >= 50));

% --- Plots ---
figure('Name', 'FIR Lowpass — Hamming Window', 'NumberTitle', 'off');
% Plot 1: FIR Coefficients
subplot(3, 1, 1);
n_axis = -(M/2) : (M/2);           % -25 to 25
stem(n_axis, h, 'filled', 'Color', [0 0.45 0.74]);
xlabel('n (sample index)');
ylabel('h(n)');
title(sprintf('FIR Coefficients h(n) [M order=%d]', M));
xlim([-25 25]);
ylim([-0.2 0.6])
grid on;

% Plot 2: Magnitude Response in dB
subplot(3, 1, 2);
plot(f_norm, H_mag_dB, 'b', 'LineWidth', 1.5);
xlabel('Normalized Frequency (\times\pi rad/sample)');
ylabel('Magnitude (dB)');
title(sprintf('Magnitude Response [M=%d, fc=%dHz, Hamming]', M, fc));
xlim([0 1]);
ylim([-150 50]);
grid on;
% Plot 3: Phase Response
subplot(3, 1, 3);
plot(f_norm, H_phase_deg, 'b', 'LineWidth', 1.5);
xlabel('Normalized Frequency (\times\pi rad/sample)');
ylabel('Phase (degrees)');
title('Phase Response');
xlim([0 1]);
grid on;
