function Full_Receiver_Verification()
% Equivalent symbol-rate model. Noise bandwidth is specified in rx_config.
p=rx_config(); rng(8);
x=(sign(randn(1,p.symbols))+1i*sign(randn(1,p.symbols)))/sqrt(2);
z=(randn(size(x))+1i*randn(size(x)))/sqrt(2);
pin=-110:2:-60;
cases=[sum(p.gain) rx_nf(p) 0.5 3 0.4];
names={'Ideal','Illustrative'};
path=fullfile(fileparts(mfilename('fullpath')),'cadence.csv');
if exist(path,'file')
    a=readtable(path);
    for j=1:height(a)
        cases(end+1,:)=[a.gain_dB(j) a.nf_dB(j) a.iq_dB(j) a.phase_deg(j) a.offset_mV(j)];
        names{end+1}=char(string(a.stage(j)));
    end
end
figure('Name','08 End-to-end');
for m=1:numel(names)
    b=zeros(size(pin)); e=b;
    for j=1:numel(pin)
        y=x;
        if m>1
            c=cases(m-1,:);
            scale=sqrt(p.R*10^((pin(j)+c(1)-30)/10));
            noise=-174+10*log10(p.bw)+c(2);
            u=scale*(x+z*10^((noise-pin(j))/20));
            q=imag(u*exp(1i*pi*c(4)/180))*10^(c(3)/20);
            [~,yi]=rx_sar(real(u),p,[],c(5)*1e-3);
            [~,yq]=rx_sar(q,p,[],c(5)*1e-3);
            y=(yi+1i*yq)/scale;
        end
        [b(j),e(j)]=rx_metrics(x,y);
    end
    subplot(2,1,1); plot(pin,b,'o-'); hold on; ylabel('BER'); grid on;
    subplot(2,1,2); plot(pin,e); hold on; ylabel('EVM (%)'); xlabel('Pin (dBm)'); grid on;
end
subplot(2,1,1); legend(names,'Location','best');
end
