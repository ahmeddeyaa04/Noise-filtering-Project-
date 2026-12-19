<<<<<<< HEAD
%% 1) Importing The Audio Files (Fixed)
[x_clean, fs_clean] = audioread('audio_clean.wav');    
[x_noisy, fs_noisy] = audioread('audio_noisy.wav');    

% Ensure both sampling rates are equal
if fs_clean ~= fs_noisy
    error('Sampling rates of clean and noisy audio do NOT match!');
end
fs = fs_clean;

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

% Fourier Transform of Clean
y = fft(x_clean);
n = length(x_clean);
f = (-n/2:n/2-1)*(fs/n);
yshift = fftshift(y);
nexttile
plot(f,abs(yshift))
xlabel('Frequency (Hz)')
ylabel('Magnitude')
title('Magnitude Spectrum - Clean')

% Plot Noisy Signal
t = (0:length(x_noisy)-1)/fs;     % Defining the time vector
nexttile
plot(t,x_noisy)
xlabel('Time (Seconds)')
title('The Noisy Signal')

% Fourier Transform of Noisy
y = fft(x_noisy);
n = length(x_noisy);
f = (-n/2:n/2-1)*(fs/n);
yshift = fftshift(y);
nexttile
plot(f,abs(yshift))
xlabel('Frequency (Hz)')
ylabel('Magnitude')
title('Magnitude')


%% Denoising - Butterworth Filter
fc = 5000;                           % cutoff frequency (Hz)
[b,a] = butter(2, fc/(fs/2));        % 2nd-order Butterworth
x_filt = filtfilt(b, a, x_noisy);    % zero-phase filtering
soundsc(x_filt, fs)

%% Error signal
errorSignal = x_filt -  x_clean;
errorSignal_power = sum(sum(errorSignal.^2))/length(errorSignal)
soundsc(errorSignal, fs)

%% Convolution (Smoothing) - FIXED
% Ensure signal is column and handle Stereo
x_filt_col = mean(x_filt, 2);         % convert to mono if stereo
h = ones(1,5)/5;                      % moving average filter
x_conv = conv(x_filt_col, h, 'same'); % convolution, keep original length
soundsc(x_conv, fs)

%% Plot Time Domain Comparison (Filtered(x_filt) vs Convolved(x_conv))
t = (0:length(x_filt_col)-1)/fs;
figure;
plot(t, x_filt_col, 'b'); hold on;
plot(t, x_conv, 'r');
legend('Filtered Signal','Convolved Signal')
xlabel('Time (s)')
title('Effect of Convolution on Denoised Signal (Time Domain)')

%% Plot Frequency Domain Comparison (Filtered(x_filt) vs Convolved(x_conv))
Y_filt = fftshift(abs(fft(x_filt_col)));
Y_conv = fftshift(abs(fft(x_conv)));
f = (-length(x_filt_col)/2:length(x_filt_col)/2-1)*(fs/length(x_filt_col));
figure;
plot(f, Y_filt, 'b'); hold on;
plot(f, Y_conv, 'r');
legend('Filtered','Convolved')
xlabel('Frequency (Hz)')
ylabel('Magnitude')
title('Frequency Spectrum After Convolution (Frequency Domain)')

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
soundsc(x_shifted, fs_original)
=======
%% 1) Importing The Audio Files (Fixed)
[x_clean, fs_clean] = audioread('audio_clean.wav');    
[x_noisy, fs_noisy] = audioread('audio_noisy.wav');    

% Ensure both sampling rates are equal
if fs_clean ~= fs_noisy
    error('Sampling rates of clean and noisy audio do NOT match!');
end
fs = fs_clean;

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

% Fourier Transform of Clean
y = fft(x_clean);
n = length(x_clean);
f = (-n/2:n/2-1)*(fs/n);
yshift = fftshift(y);
nexttile
plot(f,abs(yshift))
xlabel('Frequency (Hz)')
ylabel('Magnitude')
title('Magnitude Spectrum - Clean')

% Plot Noisy Signal
t = (0:length(x_noisy)-1)/fs;     % Defining the time vector
nexttile
plot(t,x_noisy)
xlabel('Time (Seconds)')
title('The Noisy Signal')

% Fourier Transform of Noisy
y = fft(x_noisy);
n = length(x_noisy);
f = (-n/2:n/2-1)*(fs/n);
yshift = fftshift(y);
nexttile
plot(f,abs(yshift))
xlabel('Frequency (Hz)')
ylabel('Magnitude')
title('Magnitude')


%% Denoising - Butterworth Filter
fc = 5000;                           % cutoff frequency (Hz)
[b,a] = butter(2, fc/(fs/2));        % 2nd-order Butterworth
x_filt = filtfilt(b, a, x_noisy);    % zero-phase filtering
soundsc(x_filt, fs)

%% Error signal
errorSignal = x_filt -  x_clean;
errorSignal_power = sum(sum(errorSignal.^2))/length(errorSignal)
soundsc(errorSignal, fs)

%% Convolution (Smoothing) - FIXED
% Ensure signal is column and handle Stereo
x_filt_col = mean(x_filt, 2);         % convert to mono if stereo
h = ones(1,5)/5;                      % moving average filter
x_conv = conv(x_filt_col, h, 'same'); % convolution, keep original length
soundsc(x_conv, fs)

%% Plot Time Domain Comparison (Filtered(x_filt) vs Convolved(x_conv))
t = (0:length(x_filt_col)-1)/fs;
figure;
plot(t, x_filt_col, 'b'); hold on;
plot(t, x_conv, 'r');
legend('Filtered Signal','Convolved Signal')
xlabel('Time (s)')
title('Effect of Convolution on Denoised Signal (Time Domain)')

%% Plot Frequency Domain Comparison (Filtered(x_filt) vs Convolved(x_conv))
Y_filt = fftshift(abs(fft(x_filt_col)));
Y_conv = fftshift(abs(fft(x_conv)));
f = (-length(x_filt_col)/2:length(x_filt_col)/2-1)*(fs/length(x_filt_col));
figure;
plot(f, Y_filt, 'b'); hold on;
plot(f, Y_conv, 'r');
legend('Filtered','Convolved')
xlabel('Frequency (Hz)')
ylabel('Magnitude')
title('Frequency Spectrum After Convolution (Frequency Domain)')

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
soundsc(x_shifted, fs_original)
>>>>>>> 10b713c17fb222ae97035e2ec8565690a2181cec
