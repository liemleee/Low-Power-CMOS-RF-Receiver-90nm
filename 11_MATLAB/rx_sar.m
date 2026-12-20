function [code,y] = rx_sar(v,p,w,offset)
% Bipolar input, offset binary. w = actual CDAC weights in nominal LSB.
nom=2.^(p.bits-1:-1:0);
if nargin<3 || isempty(w), w=nom; end
if nargin<4, offset=0; end
lsb=p.span/2^p.bits;
target=(v+offset+p.span/2)/lsb;
code=zeros(size(v)); dac=code;
for k=1:p.bits
    keep=target>=dac+w(k);
    dac=dac+keep*w(k);
    code=code+keep*nom(k);
end
y=(code+0.5)*lsb-p.span/2;
end
