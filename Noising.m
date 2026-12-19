<<<<<<< HEAD
[y, fs] = audioread('audio_clean.wav');

% Generate white noise same size as signal
noise = randn(size(y));

% High-pass filter to keep only high-frequency noise
fc = 5500;                       % cutoff frequency
[b,a] = butter(6, fc/(fs/2), 'high');

highNoise = 0.025 * filtfilt(b, a, noise);

%dd to the audio
y_noisy = y + highNoise;

soundsc(y_noisy, fs)

=======
[y, fs] = audioread('audio_clean.wav');

% Generate white noise same size as signal
noise = randn(size(y));

% High-pass filter to keep only high-frequency noise
fc = 5500;                       % cutoff frequency
[b,a] = butter(6, fc/(fs/2), 'high');

highNoise = 0.025 * filtfilt(b, a, noise);

%dd to the audio
y_noisy = y + highNoise;

soundsc(y_noisy, fs)

>>>>>>> 10b713c17fb222ae97035e2ec8565690a2181cec
audiowrite("audio_noisy.wav", y_noisy, fs)