clear; close all; clc;

%% (I) Analog Mod. --> Part B --> Q1
fm = 20;              
fc = 500;               
Ac = 1;                
Am = 1;  
betas = [0.2, 1, 5];

fs = 10000;
T  = 1;
t  = 0 : 1/fs : T; %%time axis array of step 1/fs from 0 --> 1s

m = Am * cos(2*pi*fm*t); %% modulating signal (message)

s_02 = Ac * cos(2*pi*fc*t + betas(1) * sin(2*pi*fm*t)); %% modulated signals
s_1  = Ac * cos(2*pi*fc*t + betas(2) * sin(2*pi*fm*t));
s_5  = Ac * cos(2*pi*fc*t + betas(3) * sin(2*pi*fm*t));

figure('Name', 'Part B - Question 1: FM Time-Domain Waveforms');

subplot(4, 1, 1);
plot(t, m, 'k', 'LineWidth', 1.2);
xlim([0 0.1]); ylim([-1.2 1.2]); grid on;
title('Message Signal m(t) = cos(2\pi \cdot 20 t)');
xlabel('Time (s)'); ylabel('Amplitude (V)');

subplot(4, 1, 2);
plot(t, s_02, 'b', 'LineWidth', 1.1);
xlim([0 0.1]); ylim([-1.2 1.2]); grid on;
title('FM Signal for \beta = 0.2');
xlabel('Time (s)'); ylabel('Amplitude (V)');

subplot(4, 1, 3);
plot(t, s_1, 'g', 'LineWidth', 1.1);
xlim([0 0.1]); ylim([-1.2 1.2]); grid on;
title('FM Signal for \beta = 1');
xlabel('Time (s)'); ylabel('Amplitude (V)');

subplot(4, 1, 4);
plot(t, s_5, 'r', 'LineWidth', 1.1);
xlim([0 0.1]); ylim([-1.2 1.2]); grid on;
title('FM Signal for \beta = 5');
xlabel('Time (s)'); ylabel('Amplitude (V)');

%% (I) Analog Mod. --> Part B --> Q2
N = length(t); %%total no. of samples = 10000
f = (-N/2 : N/2 - 1) * (fs / N); %% frequency axis, with step fs/

threshold = 0.01 * (0.5 * Ac); %% 1% of // 0.5Ac is the max Amplitude

S_02 = abs(fftshift(fft(s_02)))/ N; %% fft = fast fourier transform // fftshift = centers the graph about 0hz
S_1  = abs(fftshift(fft(s_1))) / N;
S_5  = abs(fftshift(fft(s_5))) / N;

spectra = {S_02, S_1, S_5}; %%cell array

figure('Name', 'Part B - Question 2: FM Magnitude Spectra');

for i = 1:3
    beta = betas(i); %%B
    S_mag = spectra{i};%%S
    
    pos_idx = find(f > 0); %% returns the frequency index for +ve freq. only
    f_pos   = f(pos_idx); %%f_pos = +ve frequencies only
    S_pos   = S_mag(pos_idx);%% lines up each magnitude with its opposing freq.
    
    side_idx = find((S_pos > threshold) & (abs(f_pos - fc) > 1e-6)); %%condition: checks if the peaks exceed 1% AND excludes the carrier component.
    num_side_freqs = length(side_idx);%% counts
    
    fprintf('Question 2 (beta = %.1f): Significant side frequencies = %d\n', beta, num_side_freqs);
    
    subplot(3, 1, i);
    stem(f, S_mag, 'filled', 'MarkerSize', 3); hold on;
    plot([250 750], [threshold threshold], '--r', 'LineWidth', 1);
    xlim([250 750]); ylim([0 0.55]); grid on;
    title(['Magnitude Spectrum |S(f)| for \beta = ', num2str(beta)]);
    xlabel('Frequency (Hz)'); ylabel('|S(f)| (V)');
    legend('|S(f)|', '1% Unmodulated Carrier Threshold');
end

%% (I) Analog Mod. --> Part B --> Q3
for i = 1:3
    beta = betas(i);
    S_mag = spectra{i};
    
    pos_idx = find(f > 0);
    f_pos   = f(pos_idx);
    S_pos   = S_mag(pos_idx); %%lines up the frequencies for the +ve sideband
    
    sig_all_idx = find(S_pos > threshold); %% indecies of all peaks higher than the 1% threshold
    n_max = round(max(abs(f_pos(sig_all_idx) - fc)) / fm); %%finds the furthest frequency from fc and divides it by fm to find nmax
    
    BW_spec = 2 * n_max * fm; %% 1% criterion BW
    
    delta_f = beta * fm;
    BW_carson = 2 * delta_f + 2 * fm;%%carson's BW
    
    fprintf('Question 3 (beta = %.1f): Spectrum BW = %.1f Hz | Carson BW = %.1f Hz\n', ...
            beta, BW_spec, BW_carson);
end

%% (I) Analog Mod. --> Part B --> Q4
ka = 0.2;
s_am = Ac * (1 + ka * m) .* cos(2*pi*fc*t); %% AM signal in time domain

S_am = abs(fftshift(fft(s_am))) / N; %% AM Signal in freq domain

f_pos = f(f > 0);
S_am_pos = S_am(f > 0); %% +ve sideband
am_sig_freqs = f_pos(S_am_pos > threshold); %% all indicies of AM peaks higher than 1% (Array containing all AM signal frequencies)
BW_am = max(am_sig_freqs) - min(am_sig_freqs); %% AM BW
nbfm_sig_freqs = f_pos(S_02(f > 0) > threshold); %%all indicies of NBFM peaks higher than 1% (Array containing all NBFM signal frequencies)
BW_nbfm = max(nbfm_sig_freqs) - min(nbfm_sig_freqs); %%NBFM BW

fprintf('Question 4: NBFM (beta = 0.2) BW = %.1f Hz | AM BW = %.1f Hz\n', BW_nbfm, BW_am);

figure('Name', 'Part B - Question 4: NBFM (beta = 0.2) vs AM Spectrum');
stem(f, S_02, 'b', 'filled', 'MarkerSize', 4); hold on;
stem(f, S_am, 'r', 'MarkerSize', 4);
xlim([420 580]); ylim([0 0.55]); grid on;
title('Narrowband FM (\beta = 0.2) vs. AM Spectrum');
xlabel('Frequency (Hz)'); ylabel('Magnitude (V)');
legend('NBFM (\beta = 0.2)', 'AM (k_a = 0.2)');