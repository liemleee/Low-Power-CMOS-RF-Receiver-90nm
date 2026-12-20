function Noise_Figure_Sensitivity()
p=rx_config(); nf=rx_nf(p);
fprintf('NF %.2f dB, thermal sensitivity %.2f dBm\n',nf,-174+10*log10(p.bw)+nf+p.snr);
g=0:30; bw=(0.2:0.1:5)*1e6;
figure('Name','03 Noise'); subplot(1,2,1); hold on;
for a=1:6
    p.nf(1)=a; v=zeros(size(g));
    for k=1:numel(g), p.gain(1)=g(k); v(k)=rx_nf(p); end
    plot(g,v);
end
xlabel('LNA gain (dB)'); ylabel('Cascade NF (dB)'); title('LNA NF 1 to 6 dB');
subplot(1,2,2); plot(bw/1e6,-174+10*log10(bw)+nf+p.snr);
xlabel('Noise bandwidth (MHz)'); ylabel('Sensitivity (dBm)'); grid on;
end
