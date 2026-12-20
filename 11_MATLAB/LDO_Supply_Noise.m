function LDO_Supply_Noise()
p=rx_config(); N=16384; k=997; t=(0:N-1)/N;
v=0.45*p.span*sin(2*pi*k*t);
mv=[0 1 5 10 20 50]; psrr=[0 30 60];
figure('Name','07 Supply coupling');
for db=psrr
    sn=zeros(size(mv));
    for j=1:numel(mv)
        ripple=mv(j)*1e-3*10^(-db/20)*sin(2*pi*163*t);
        [~,y]=rx_sar(v+ripple,p);
        sn(j)=rx_sndr(y,k);
    end
    plot(mv,sn,'o-'); hold on;
end
xlabel('Peak input ripple (mV)'); ylabel('SNDR (dB)'); grid on;
legend('0 dB','30 dB','60 dB'); title('Equivalent supply-to-input rejection');
end
