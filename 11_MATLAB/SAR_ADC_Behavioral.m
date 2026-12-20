function SAR_ADC_Behavioral()
p=rx_config(); rng(6);
N=16384; k=997; levels=2^p.bits;
v=0.49*p.span*sin(2*pi*k*(0:N-1)/N);
ramp=p.span*(((0:levels*64-1)+0.5)/(levels*64)-0.5);
w=2.^(p.bits-1:-1:0);
figure('Name','06 SAR');
for mode=1:2
    offset=0; noise=zeros(size(v));
    if mode==2
        w=w+0.02*sqrt(w).*randn(size(w));
        offset=0.4e-3; noise=0.2e-3*randn(size(v));
    end
    [~,y]=rx_sar(v+noise,p,w,offset);
    codes=rx_sar(ramp,p,w,offset);
    dnl=accumarray(codes(:)+1,1,[levels 1])/64-1;
    inl=cumsum(dnl);
    [sn,sf]=rx_sndr(y,k);
    if mode==1, assert(all(dnl==0) && sn>59); end
    fprintf('SAR case %d: SNDR %.2f dB, SFDR %.2f dB, ENOB %.2f bits\n',mode,sn,sf,(sn-1.76)/6.02);
    a=abs(fft(y))/N;
    subplot(2,2,1); plot(ramp,codes); hold on; title('Transfer');
    subplot(2,2,2); plot((0:N/2)*p.fs/N/1e6,20*log10(a(1:N/2+1)/a(k+1)+eps)); hold on; title('MHz / dBc');
    subplot(2,2,3); plot(dnl); hold on; title('DNL (LSB)');
    subplot(2,2,4); plot(inl); hold on; title('INL (LSB)');
end
legend('Ideal','Mismatch + offset');
end
