clc;close all;clear all

XX=load('D:\Various\Job\job_project\Atie_NejadEbrahim\lfpprojcet\Control\C_1_1');

%%%%down sample data from 10kHz to 1kHz
downsampled_sig = downsample(XX,10);
Fs=1000;%sampling frequency
%%% apply modified line noise filter
line_noise_free_sig = removeLineNoise_SpectrumEstimation(downsampled_sig, 1000,'LF = 50, NH = 4, M = 512');

%%%######Highpass filter for ECG signal
[b,a] = butter(4,2.5/500,'high');

high_passed_line_noise_free_sig = filter(b,a,line_noise_free_sig);

x=high_passed_line_noise_free_sig;

%%%%%%%%%%%%%%%%%compute Spectra for total length of signal
win_L=1000;
Pxx_total=pwelch(x,win_L,.75*win_L,2^nextpow2(win_L),Fs);%compute wech psd
pband_theta_total = bandpower(x,Fs,[4 8]);
pband_Beta_total = bandpower(x,Fs,[15 30]);
pband_LowGamma_total = bandpower(x,Fs,[30 120]);
pband_HighGamma_total= bandpower(x,Fs,[120 300]);
%%%%%%%%%%%%Compute Parameters for through time
window_length=2000;%% 2sec%% window length
win_shift=200; %%%90% overlap %%% window shift
for i=1:round((length(high_passed_line_noise_free_sig)-window_length)/win_shift)
    sig=high_passed_line_noise_free_sig((i-1)*win_shift+1:(i-1)*win_shift+window_length);
    pband_theta(i) = bandpower(sig,Fs,[4 8]);
    pband_Beta(i) = bandpower(sig,Fs,[15 30]);
    pband_LowGamma(i) = bandpower(sig,Fs,[30 120]);
    pband_HighGamma(i) = bandpower(sig,Fs,[120 300]);
    Sampen(i)=sampen(sig, 5, 0.5,'chebychev');%%%Sample Entropy
end

pband_Beta_subj=pband_Beta;
pband_theta_subj=pband_theta;
pband_LowGamma_subj=pband_LowGamma;
pband_HighGamma_subj=pband_HighGamma;
Sampen_subj=Sampen;
