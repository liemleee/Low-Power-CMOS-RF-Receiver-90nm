function Ideal_RF_Receiver()
% Complex envelope. Use a scaled IF to illustrate real mixing.
p = rx_config(); rng(1);
x = (sign(randn(1,p.symbols))+1i*sign(randn(1,p.symbols)))/sqrt(2);
u = kron(x,ones(1,p.sps));
t = (0:numel(u)-1)/p.fs;
lo = exp(2i*pi*2*p.rs*t);
rf = real(u.*lo);
mixed = 2*rf.*conj(lo);
y = mean(reshape(mixed,p.sps,[]),1);
[b,e] = rx_metrics(x,y);
fprintf('Ideal BER %.3g, EVM %.4g %%\n',b,e);
assert(b==0 && e<1e-6);
figure('Name','01 Ideal QPSK');
subplot(2,2,1); stairs([real(x(1:16));real(y(1:16))]'); title('I: TX / RX');
subplot(2,2,2); plot(real(y),imag(y),'.'); axis equal; title('RX I/Q');
for k=1:2
    if k==1, s=rf; else, s=mixed; end
    subplot(2,2,k+2);
    plot((-1000:999)*p.fs/2000/1e6,abs(fftshift(fft(s(1:2000))))/2000);
    xlabel('MHz'); title(sprintf('Spectrum %d: IF / mixed',k));
end
end
