%% FINAL PROJECT: Periodic Signal Recovery in Live Audio
%  Lab Group 11 | LBYDISP S26
%  Members:
%  Daniel Jedrick Dabuit
%  Marion Zane Melanio
%  Tara Ysabel Uy
%  Method (strictly per proposal):
%    - LTI System modeled as a Periodic Signal Estimator
%    - FIR Filter h(k): non-zero coefficients spaced at period T
%    - Applied via the Convolution Sum: y(n) = sum_{k=0}^{M-1} h(k)*x(n-k)
%    - "Flip, Shift, Multiply, Add" operations via conv()
%    - Random noise q(n) is averaged out as N grows large
%
%  Metrics (per proposal):
%    - SNR in the frequency domain (before vs. after)
%    - Correlation Coefficient (recovered vs. clean reference)
%    - Subplot: time domain + frequency spectrum (FFT magnitude)

clear; clc; close all;

% =========================================================================
% TRIAL 1: Synthetic Data
% Purpose: Verify the Convolution Sum and Periodic Estimator against a
%          known clean reference before applying to real audio.
% =========================================================================
disp('=================================================================');
disp('--- Running Trial 1: Synthetic Data Verification ---');
disp('=================================================================');

fs_syn = 8000;                        % Sampling frequency (8 kHz)
t_syn = 0:1/fs_syn:1-1/fs_syn;        % 1-second time vector
f0_syn = 440;                         % Known frequency: A4 (440 Hz)

% Generate clean signal s(n) and noisy signal x(n) = s(n) + q(n)
s_clean_syn = sin(2*pi*f0_syn*t_syn);
q_syn = 1.5 * randn(size(t_syn));
x_noisy_syn = s_clean_syn + q_syn;

% Design FIR h(k) — Periodic Impulse Train
%   h(k) = 1/M  at k = 0, T, 2T, ..., (M-1)T
%   h(k) = 0    otherwise
T_syn = round(fs_syn / f0_syn);       % Period T in samples = fs / f0
M_syn = 20;                           % Number of periods to average (M)
h_syn = zeros(M_syn * T_syn, 1);
h_syn(1:T_syn:end) = 1 / M_syn;

% Apply Convolution Sum: y(n) = sum_{k=0}^{M-1} h(k) * x(n-k)
% conv() performs the Flip, Shift, Multiply, and Add operations
y_syn = conv(x_noisy_syn, h_syn, 'same');

% Trial 1 Metrics
% A. SNR (Frequency Domain)
%    True noise power is computable because we have the clean reference s(n).
N_syn = length(s_clean_syn);
f_ax_syn = fs_syn * (0:N_syn/2) / N_syn;

P_clean = (abs(fft(s_clean_syn)) / N_syn).^2;  P_clean = P_clean(1:N_syn/2+1);
P_noisy = (abs(fft(x_noisy_syn)) / N_syn).^2;  P_noisy = P_noisy(1:N_syn/2+1);
P_recov = (abs(fft(y_syn))       / N_syn).^2;  P_recov = P_recov(1:N_syn/2+1);

snr1_before = 10*log10(sum(P_clean) / (sum(abs(P_noisy - P_clean)) + eps));
snr1_after  = 10*log10(sum(P_clean) / (sum(abs(P_recov - P_clean)) + eps));

fprintf('\n[Trial 1] SNR Before: %.2f dB\n', snr1_before);
fprintf('[Trial 1] SNR After : %.2f dB\n',  snr1_after);

% B. Correlation Coefficient (recovered vs. known clean reference)
cc1 = corrcoef(s_clean_syn, y_syn);
fprintf('[Trial 1] Correlation Coefficient: %.4f\n', cc1(1,2));

% C. Subplot: Time Domain + Frequency Spectrum
figure('Name','Trial 1 - Synthetic','Position',[50 50 1100 650]);

subplot(2,3,1); plot(t_syn, s_clean_syn, 'g', 'LineWidth', 1);
title('Clean Signal s(n)'); xlabel('Time (s)'); ylabel('Amplitude');
xlim([0 0.02]);

subplot(2,3,2); plot(t_syn, x_noisy_syn, 'r', 'LineWidth', 0.8);
title('Noisy Signal x(n) = s(n) + q(n)'); xlabel('Time (s)'); ylabel('Amplitude');
xlim([0 0.02]);

subplot(2,3,3); plot(t_syn, y_syn, 'b', 'LineWidth', 1);
title('Recovered Signal y(n)'); xlabel('Time (s)'); ylabel('Amplitude');
xlim([0 0.02]);

subplot(2,3,4); plot(f_ax_syn, 10*log10(P_clean+eps), 'g', 'LineWidth', 1);
title('Spectrum: Clean s(n)'); xlabel('Freq (Hz)'); ylabel('|FFT| (dB)');
xlim([0 2000]);

subplot(2,3,5); plot(f_ax_syn, 10*log10(P_noisy+eps), 'r', 'LineWidth', 0.8);
title('Spectrum: Noisy x(n)'); xlabel('Freq (Hz)'); ylabel('|FFT| (dB)');
xlim([0 2000]);

subplot(2,3,6); plot(f_ax_syn, 10*log10(P_recov+eps), 'b', 'LineWidth', 1);
title('Spectrum: Recovered y(n)'); xlabel('Freq (Hz)'); ylabel('|FFT| (dB)');
xlim([0 2000]);

sgtitle(sprintf('Trial 1 — Synthetic | SNR: %.2f dB → %.2f dB | Corr: %.4f', ...
    snr1_before, snr1_after, cc1(1,2)));

% =========================================================================
% TRIAL 2: Real-World Data (TikTok Live Recording — LG11.wav)
% Purpose: Apply the same FIR Periodic Estimator to recover the melody
%          from a live recording corrupted by crowd noise.
%
% f0 = 200 Hz (Ab3/G#3) — verified by spectral analysis of LG11.wav.
% The vocal fundamental was consistently detected at 196–208 Hz across
% the full recording. T is therefore a known parameter, same as Trial 1.
%
% NOTE ON M (Number of periods to average):
%   A large M (e.g. 20) causes a strong "comb filter" effect where only exact
%   harmonics of f0 pass through, creating a buzzy/robotic artifact.
%   M = 5 averages enough periods to suppress random noise while keeping
%   the comb teeth wide enough to preserve natural vocal timbre.
%   This is consistent with the proposal's principle that noise averages
%   out as N grows; M controls the trade-off between noise reduction and
%   tonal naturalness.
% =========================================================================
disp(' ');
disp('=================================================================');
disp('--- Running Trial 2: Real-World TikTok Audio (LG11.wav) ---');
disp('Applying convolution sum to full audio... please wait.');
disp('=================================================================');

try
    % 1. Load and Preprocess
    [x_audio, fs] = audioread('LG11.wav');
    x_audio = mean(x_audio, 2);              % Convert stereo to mono
    x_audio = x_audio / max(abs(x_audio));   % Normalize to [-1, 1]
    t_audio = (0:length(x_audio)-1) / fs;

    % 2. Design FIR h(k) — same structure as Trial 1, different T and M
    %    f0 = 200 Hz verified from spectral analysis of LG11.wav
    f0_audio = 200;                           % Hz — Ab3/G#3
    T_audio = round(fs / f0_audio);           % Period in samples (44100/200 = 220)
    M_audio = 5;                              % Periods to average — kept low to
                                              % reduce comb filter buzzing while
                                              % still averaging out random noise
    h_audio = zeros(M_audio * T_audio, 1);
    h_audio(1:T_audio:end) = 1 / M_audio;

    % 3. Apply Convolution Sum: y(n) = sum_{k=0}^{M-1} h(k) * x(n-k)
    %    conv() performs the Flip, Shift, Multiply, and Add operations
    y_audio = conv(x_audio, h_audio, 'same');
    y_audio = y_audio / (max(abs(y_audio)) + eps); % Normalize to [-1, 1]

    % Trial 2 Metrics
    % A. SNR (Frequency Domain)
    %    No ground-truth clean signal for real audio.
    %    Noise is estimated as the removed component: x(n) - y(n).
    L = length(x_audio);
    f_axis = fs * (0:L/2) / L;

    P2_noisy = (abs(fft(x_audio)) / L).^2;  P2_noisy = P2_noisy(1:L/2+1);
    P2_recov = (abs(fft(y_audio)) / L).^2;  P2_recov = P2_recov(1:L/2+1);
    P2_noise = (abs(fft(x_audio - y_audio)) / L).^2;  P2_noise = P2_noise(1:L/2+1);

    snr2_before = 10*log10(sum(P2_noisy) / (sum(P2_noise) + eps));
    snr2_after  = 10*log10(sum(P2_recov)  / (sum(P2_noise) + eps));

    fprintf('\n[Trial 2] SNR Before: %.2f dB\n', snr2_before);
    fprintf('[Trial 2] SNR After : %.2f dB\n',  snr2_after);

    % B. Correlation Coefficient
    %    Compares recovered output to original noisy input.
    %    Note: a studio/clean version of the song would give a stronger
    %    reference for this metric, per the proposal.
    cc2 = corrcoef(x_audio, y_audio);
    fprintf('[Trial 2] Correlation Coefficient: %.4f\n', cc2(1,2));

    % C. Subplot: Time Domain + Frequency Spectrum
    figure('Name','Trial 2 - LG11.wav','Position',[50 50 1000 600]);

    subplot(2,2,1); plot(t_audio, x_audio, 'r', 'LineWidth', 0.5);
    title('Time Domain: Noisy Live Audio x(n)');
    xlabel('Time (s)'); ylabel('Amplitude');

    subplot(2,2,2); plot(t_audio, y_audio, 'b', 'LineWidth', 0.5);
    title('Time Domain: Recovered Audio y(n)');
    xlabel('Time (s)'); ylabel('Amplitude');

    subplot(2,2,3); plot(f_axis, 10*log10(P2_noisy+eps), 'r', 'LineWidth', 0.8);
    title('Freq Spectrum: Noisy x(n)');
    xlabel('Freq (Hz)'); ylabel('|FFT| (dB)'); xlim([0 4000]);

    subplot(2,2,4); plot(f_axis, 10*log10(P2_recov+eps), 'b', 'LineWidth', 0.8);
    title('Freq Spectrum: Recovered y(n)');
    xlabel('Freq (Hz)'); ylabel('|FFT| (dB)'); xlim([0 4000]);

    sgtitle(sprintf('Trial 2 — LG11.wav | f0=%.0f Hz | M=%d | SNR: %.2f dB → %.2f dB | Corr: %.4f', ...
        f0_audio, M_audio, snr2_before, snr2_after, cc2(1,2)));
    
    % =====================================================================
    % D. Combine, Play, and Save (The Whole Audio)
    % First is the original .wav and the Second is the recovered .wav
    % =====================================================================
    
    % Concatenate the two signals: Noisy first, then Recovered for
    % comparison of the original and recovered
    % We add a small 1-second gap of silence (zeros) between them
    silence_gap = zeros(fs, 1); 
    combined_audio = [x_audio; silence_gap; y_audio];
    
    disp(' ');
    disp('Playing the Combined Audio (Original -> Silence -> Recovered)...');
    sound(combined_audio, fs);
    
    % Save as a single file for the final project submission
    audiowrite('LG11_FullComparison.wav', combined_audio, fs);
    disp('Success! Combined file saved as: LG11_FullComparison.wav');

catch ME
    disp('ERROR: Make sure LG11.wav is in the same folder as this script.');
    disp(ME.message);
end
