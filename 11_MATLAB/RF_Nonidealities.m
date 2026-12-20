function RF_Nonidealities()
p=rx_config(); rng(4);
x=(sign(randn(1,p.symbols))+1i*sign(randn(1,p.symbols)))/sqrt(2);
a=linspace(0,1,21); t=(0:p.symbols-1)/p.rs;
names={'Gain (dB)','Phase (deg)','DC (mV)','CFO (kHz)'};
limits=[3 10 20 100]; figure('Name','04 Impairments');
for k=1:4
    b=zeros(size(a)); e=b;
    for n=1:numel(a)
        v=a(n)*limits(k);
        switch k
            case 1, y=real(x)+1i*imag(x)*10^(v/20);
            case 2, y=real(x)+1i*imag(x*exp(1i*pi*v/180));
            case 3, y=x+v/100; % normalized to 100 mV complex RMS
            case 4, y=x.*exp(2i*pi*v*1000*t);
        end
        [b(n),e(n)]=rx_metrics(x,y);
    end
    subplot(2,2,k); plot(a*limits(k),[e;100*b]'); xlabel(names{k});
    legend('EVM %','BER %'); grid on;
end
end
