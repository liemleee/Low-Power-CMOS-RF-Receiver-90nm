function [sndr,sfdr] = rx_sndr(y,k)
% Coherent real sine, k cycles in the record. Remove DC only.
v=abs(fft(y(:))).^2;
v=v(2:floor(numel(y)/2)+1); v(end)=v(end)/2;
sig=v(k); v(k)=0;
sndr=10*log10(sig/sum(v)); sfdr=10*log10(sig/max(v));
end
