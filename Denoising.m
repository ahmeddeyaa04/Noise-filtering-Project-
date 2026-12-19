<<<<<<< HEAD
%% Importing The Audio Files
[x_clean, fs] = audioread('audio_clean.wav');  % fs is the sampling rate.
[x_noisy, fs] = audioread('audio_noisy.wav');

%% Listen to The Clean Signal
soundsc(x_clean, fs)

%% Listen to The Noisy Signal
soundsc(x_noisy, fs)

%% T-Domain & F-Domian 4 Noisy & Clean Signals
% Ploting The Clean Signal
t = (0:length(x_clean)-1)*1/fs;  % Defining the time vector.
tiledlayout(2,2)
nexttile
plot(t,x_clean)
xlabel('Time (Seconds)')
title('The clean signal')

% Computing its Fourier Transform
y = fft(x_clean);
n = length(x_clean);
f = (-n/2:n/2-1)*(fs/n);
yshift = fftshift(y);
nexttile
plot(f,abs(yshift))
xlabel('Frequency (Hz)')
ylabel('Magnitude')
title('Magnitude')


% Ploting The Noisy Signal
t = (0:length(x_noisy)-1)*1/fs;  % Defining the time vector.
nexttile
plot(t,x_noisy)
xlabel('Time (Seconds)')
title('The Noisy signal')

% Computing its Fourier Transform
y = fft(x_noisy);
n = length(x_noisy);
f = (-n/2:n/2-1)*(fs/n);
yshift = fftshift(y);
nexttile
plot(f,abs(yshift))
xlabel('Frequency (Hz)')
ylabel('Magnitude')
title('Magnitude')
%% Denoising
fc = 5000;                           % cutoff frequency (Hz)
[b,a] = butter(5, fc/(fs/2));        % 5th-order Butterworth
x_filt = filtfilt(b, a, x_noisy);    % zero-phase filtering

soundsc(x_filt, fs)

%% Error signal
errorSignal = x_filt - x_clean;
errorSignal_power = sum(sum(errorSignal.^2))/length(errorSignal)

soundsc(errorSignal, fs)
%% Time Scaling (Speed Up / Slow Down) - Pitch Preserved
a = 2;   
y_stretch = stretchAudio(x_filt, a);  
t_stretch = (0:length(y_stretch)-1)/fs;

% Listen to the stretched signal
soundsc(y_stretch, fs)
pause(length(y_stretch)/fs + 1)

% 2) FFT for comparison (Original filtered vs Stretched)
N1 = length(x_filt);
N2 = length(y_stretch);
X1 = fftshift(abs(fft(x_filt)));
f1 = (-N1/2:N1/2-1)*(fs/N1);
X2 = fftshift(abs(fft(y_stretch)));
f2 = (-N2/2:N2/2-1)*(fs/N2);

% Plot time-domain comparison
figure;
tiledlayout(2,2)
nexttile
plot((0:N1-1)/fs, x_filt)
title('Filtered Signal (Before Time Scaling)')
xlabel('Time (sec)')
nexttile
plot(t_stretch, y_stretch)
title(['Time-Stretched Signal (a = ' num2str(a) ')'])
xlabel('Time (sec)')

% Plot frequency-domain comparison
nexttile
plot(f1, X1)
title('Spectrum Before Time Scaling')
xlabel('Frequency (Hz)')
nexttile
plot(f2, X2)
title(['Spectrum After Time Scaling (Pitch Preserved, a = ' num2str(a) ')'])
xlabel('Frequency (Hz)')
%% Time Scaling (Speed Up / Slow Down) - Pitch Preserved
a = 2;   
y_stretch = stretchAudio(x_filt, a);  
t_stretch = (0:length(y_stretch)-1)/fs;

% Listen to the stretched signal
soundsc(y_stretch, fs)
pause(length(y_stretch)/fs + 1)
%% Time Shifting
x_original = x_filt;   
fs_original = fs;

if size(x_original,2) > 1
    x_original = mean(x_original, 2);
end
tau = 0.4;  
N = length(x_original);
t = (0:N-1)/fs_original;
t_shifted = t - tau;
x_shifted = interp1(t, x_original, t_shifted, 'linear', 0);
% plot
figure;
plot(t, x_original, 'b'); hold on
plot(t, x_shifted, 'r')
legend('Original (Filtered)', 'Shifted')
xlabel('Time (sec)')
ylabel('Amplitude')
title(['Time Shifting Effect (\tau = ' num2str(tau) ' sec)'])
%listen
=======
%% Importing The Audio Files
[x_clean, fs] = audioread('audio_clean.wav');  % fs is the sampling rate.
[x_noisy, fs] = audioread('audio_noisy.wav');

%% Listen to The Clean Signal
soundsc(x_clean, fs)

%% Listen to The Noisy Signal
soundsc(x_noisy, fs)

%% T-Domain & F-Domian 4 Noisy & Clean Signals
% Ploting The Clean Signal
t = (0:length(x_clean)-1)*1/fs;  % Defining the time vector.
tiledlayout(2,2)
nexttile
plot(t,x_clean)
xlabel('Time (Seconds)')
title('The clean signal')

% Computing its Fourier Transform
y = fft(x_clean);
n = length(x_clean);
f = (-n/2:n/2-1)*(fs/n);
yshift = fftshift(y);
nexttile
plot(f,abs(yshift))
xlabel('Frequency (Hz)')
ylabel('Magnitude')
title('Magnitude')


% Ploting The Noisy Signal
t = (0:length(x_noisy)-1)*1/fs;  % Defining the time vector.
nexttile
plot(t,x_noisy)
xlabel('Time (Seconds)')
title('The Noisy signal')

% Computing its Fourier Transform
y = fft(x_noisy);
n = length(x_noisy);
f = (-n/2:n/2-1)*(fs/n);
yshift = fftshift(y);
nexttile
plot(f,abs(yshift))
xlabel('Frequency (Hz)')
ylabel('Magnitude')
title('Magnitude')
%% Denoising
fc = 5000;                           % cutoff frequency (Hz)
[b,a] = butter(5, fc/(fs/2));        % 5th-order Butterworth
x_filt = filtfilt(b, a, x_noisy);    % zero-phase filtering

soundsc(x_filt, fs)

%% Error signal
errorSignal = x_filt - x_clean;
errorSignal_power = sum(sum(errorSignal.^2))/length(errorSignal)

soundsc(errorSignal, fs)
%% Time Scaling (Speed Up / Slow Down) - Pitch Preserved
a = 2;   
y_stretch = stretchAudio(x_filt, a);  
t_stretch = (0:length(y_stretch)-1)/fs;

% Listen to the stretched signal
soundsc(y_stretch, fs)
pause(length(y_stretch)/fs + 1)

% 2) FFT for comparison (Original filtered vs Stretched)
N1 = length(x_filt);
N2 = length(y_stretch);
X1 = fftshift(abs(fft(x_filt)));
f1 = (-N1/2:N1/2-1)*(fs/N1);
X2 = fftshift(abs(fft(y_stretch)));
f2 = (-N2/2:N2/2-1)*(fs/N2);

% Plot time-domain comparison
figure;
tiledlayout(2,2)
nexttile
plot((0:N1-1)/fs, x_filt)
title('Filtered Signal (Before Time Scaling)')
xlabel('Time (sec)')
nexttile
plot(t_stretch, y_stretch)
title(['Time-Stretched Signal (a = ' num2str(a) ')'])
xlabel('Time (sec)')

% Plot frequency-domain comparison
nexttile
plot(f1, X1)
title('Spectrum Before Time Scaling')
xlabel('Frequency (Hz)')
nexttile
plot(f2, X2)
title(['Spectrum After Time Scaling (Pitch Preserved, a = ' num2str(a) ')'])
xlabel('Frequency (Hz)')
%% Time Scaling (Speed Up / Slow Down) - Pitch Preserved
a = 2;   
y_stretch = stretchAudio(x_filt, a);  
t_stretch = (0:length(y_stretch)-1)/fs;

% Listen to the stretched signal
soundsc(y_stretch, fs)
pause(length(y_stretch)/fs + 1)
%% Time Shifting
x_original = x_filt;   
fs_original = fs;

if size(x_original,2) > 1
    x_original = mean(x_original, 2);
end
tau = 0.4;  
N = length(x_original);
t = (0:N-1)/fs_original;
t_shifted = t - tau;
x_shifted = interp1(t, x_original, t_shifted, 'linear', 0);
% plot
figure;
plot(t, x_original, 'b'); hold on
plot(t, x_shifted, 'r')
legend('Original (Filtered)', 'Shifted')
xlabel('Time (sec)')
ylabel('Amplitude')
title(['Time Shifting Effect (\tau = ' num2str(tau) ' sec)'])
%listen
>>>>>>> 10b713c17fb222ae97035e2ec8565690a2181cec
soundsc(x_shifted, fs_original)