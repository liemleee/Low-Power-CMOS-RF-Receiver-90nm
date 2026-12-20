function Receiver_Gain_Budget()
p=rx_config(); pin=-110:-20;
vin=sqrt(p.R*10.^((pin-30)/10));
g=0:5:40;
out=10.^((sum(p.gain(1:3))+g')/20)*vin;
figure('Name','02 Gain'); semilogy(pin,out'); hold on;
limit=p.span/(2*sqrt(2)); % sine full scale
semilogy(pin,limit*ones(size(pin)),'k--');
grid on; xlabel('Pin (dBm)'); ylabel('Output (V RMS)');
title('PGA 0 to 40 dB, dashed = sine limit');
fprintf('At %g dBm, %.2f mV RMS at maximum gain\n',p.pin,...
    1e3*sqrt(p.R*10^((p.pin-30)/10))*10^(sum(p.gain)/20));
end
