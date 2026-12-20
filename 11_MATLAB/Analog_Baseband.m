function Analog_Baseband()
p=rx_config(); f=logspace(4,7,500);
figure('Name','05 Analog LPF');
for n=2:5
    h=1./sqrt(1+(f/(p.bw/2)).^(2*n));
    semilogx(f/1e6,20*log10(h)); hold on;
end
grid on; legend('2','3','4','5'); xlabel('MHz'); ylabel('Magnitude (dB)');
title('Analog Butterworth order');
end
