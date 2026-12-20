function nf = rx_nf(p)
f=10.^(p.nf/10);
nf=10*log10(f(1)+sum((f(2:end)-1)./cumprod(10.^(p.gain(1:end-1)/10))));
end
