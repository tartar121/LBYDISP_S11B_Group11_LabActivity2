%% LAB PROJECT: Periodic Signal Recovery in Live Audio
clear; clc; close all;

% =========================================================================
% TRIAL 1: Synthetic Data (Known Periodic Sinusoid + Gaussian Noise)
% =========================================================================
disp('--- Running Trial 1: Synthetic Data ---');

fs_syn = 8000;                 % Synthetic sampling frequency (8 kHz)
t_syn = 0:1/fs_syn:1-1/fs_syn; % 1-second duration
f0_syn = 440;                  % Fundamental frequency of our clean signal (A4 note)

% 1. Generate Clean Signal and Noisy Signal
s_clean_syn = sin(2*pi*f0_syn*t_syn); 
noise_syn = 1.5 * randn(size(t_syn)); % Gaussian noise
x_noisy_syn = s_clean_syn + noise_syn;

% 2. Design the FIR Filter h(k) for Periodic Estimation
period_samples_syn = round(fs_syn / f0_syn); 
num_periods = 20; % Number of periods to average over (M)

h_syn = zeros(num_periods * period_samples_syn, 1);
h_syn(1:period_samples_syn:end) = 1 / num_periods; % Average out the noise

% 3. Apply Convolution Sum
y_recovered_syn = conv(x_noisy_syn, h_syn, 'same');

% =========================================================================
% TRIAL 2: Real-World Data (TikTok Live Recording) - MAXIMUM VOCAL FOCUS
% =========================================================================
disp('--- Running Trial 2: Real-World TikTok Audio (Full Length) ---');
disp('Please wait... Processing the entire audio file. MATLAB will be "Busy" for a minute.');

audio_file = 'tiktok_live.wav'; 

try
    % 1. Preprocessing
    [x_audio, fs] = audioread(audio_file);
    x_audio = mean(x_audio, 2); % Convert to Mono (1D array)
    
    % PROCESSSING THE FULL AUDIO (No more 10-second limit!)
    t_audio = (0:length(x_audio)-1) / fs;
    
    % 2. Bandpass Filter (Tighter Range para mas boses lang ang makuha)
    f_low = 300;   % Hz (Tinanggal ang deep bass)
    f_high = 2500; % Hz (Tinanggal ang matitinis na hiyawan)
    [b, a] = butter(4, [f_low, f_high]/(fs/2), 'bandpass');
    x_bp = filtfilt(b, a, x_audio);
    
    % 3. Frame-Based Periodic Filtering with Overlap-Add (OLA)
    frame_length = round(0.04 * fs);    % 40ms frame para makasunod sa pitch ng boses
    hop_size = round(frame_length / 2); % 50% overlap
    win = hamming(frame_length);        % Window para iwas "basag"      
    
    y_recovered_audio = zeros(size(x_bp));
    weight_sum = zeros(size(x_bp));
    
    % Human vocal range limit (80Hz - 600Hz)
    min_lag = round(fs / 600);
    max_lag = round(fs / 80);
    
    for i = 1:hop_size:(length(x_bp) - frame_length)
        frame = x_bp(i : i+frame_length-1);
        
        % Find Dominant Period (T) using Autocorrelation
        [r, lags] = xcorr(frame, max_lag, 'coeff');
        
        valid_idx = (lags >= min_lag) & (lags <= max_lag);
        r_valid = r(valid_idx);
        lags_valid = lags(valid_idx);
        
        [~, loc] = max(r_valid);
        
        if isempty(loc)
            period_samples_audio = round(fs/200); % Fallback
        else
            period_samples_audio = lags_valid(loc);
        end
        
        % Design FIR Filter (num_periods_audio = 3 para mas aggressive ang noise reduction)
        num_periods_audio = 3; 
        h_audio = zeros(num_periods_audio * period_samples_audio, 1);
        h_audio(1:period_samples_audio:end) = 1 / num_periods_audio;
        
        % Apply Convolution and Windowing
        frame_filtered = conv(frame, h_audio, 'same');
        frame_windowed = frame_filtered .* win; 
        
        % Overlap-Add Method
        y_recovered_audio(i : i+frame_length-1) = y_recovered_audio(i : i+frame_length-1) + frame_windowed;
        weight_sum(i : i+frame_length-1) = weight_sum(i : i+frame_length-1) + win;
    end
    
    % Normalize Overlaps
    valid_idx = weight_sum > 0;
    y_recovered_audio(valid_idx) = y_recovered_audio(valid_idx) ./ weight_sum(valid_idx);
    y_recovered_audio = y_recovered_audio / max(abs(y_recovered_audio));
    
    % =====================================================================
    % METRICS & VISUALIZATION
    % =====================================================================
    
    % A. SNR Calculation
    estimated_noise = x_audio - y_recovered_audio;
    snr_before = 10 * log10(var(x_audio) / var(estimated_noise));
    snr_after = 10 * log10(var(y_recovered_audio) / var(estimated_noise));
    fprintf('SNR Before Processing: %.2f dB\n', snr_before);
    fprintf('SNR After Processing: %.2f dB\n', snr_after);
    
    % B. Plotting Subplots
    L = length(x_audio);
    f_axis = fs * (0:(L/2)) / L;
    
    Y_noisy = fft(x_audio);
    P1_noisy = abs(Y_noisy(1:L/2+1) / L);
    P1_noisy(2:end-1) = 2 * P1_noisy(2:end-1);
    
    Y_rec = fft(y_recovered_audio);
    P1_rec = abs(Y_rec(1:L/2+1) / L);
    P1_rec(2:end-1) = 2 * P1_rec(2:end-1);

    figure('Name', 'Live Audio Recovery Results', 'Position', [100, 100, 1000, 600]);
    
    subplot(2, 2, 1);
    plot(t_audio, x_audio, 'r');
    title('Time Domain: Noisy Live Audio'); xlabel('Time (s)'); ylabel('Amplitude');
    
    subplot(2, 2, 2);
    plot(t_audio, y_recovered_audio, 'b');
    title('Time Domain: Recovered Audio'); xlabel('Time (s)'); ylabel('Amplitude');
    
    subplot(2, 2, 3);
    plot(f_axis, P1_noisy, 'r');
    title('Frequency Spectrum: Noisy'); xlabel('Freq (Hz)'); ylabel('|FFT|'); xlim([0 3000]);
    
    subplot(2, 2, 4);
    plot(f_axis, P1_rec, 'b');
    title('Frequency Spectrum: Recovered'); xlabel('Freq (Hz)'); ylabel('|FFT|'); xlim([0 3000]);

    % C. Play & Save
    disp('Processing complete! Playing final audio...');
    sound(y_recovered_audio, fs);
    audiowrite('recovered_tiktok_audio_FINAL.wav', y_recovered_audio, fs);
    disp('Success! Saved output as: recovered_tiktok_audio_FINAL.wav');
    
catch ME
    disp('Error: Make sure "tiktok_live.wav" is in the exact same folder as this script.');
    disp(ME.message);
end