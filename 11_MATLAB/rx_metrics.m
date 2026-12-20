function [ber,evm] = rx_metrics(x,y)
% Known timing, no phase recovery. EVM includes gain error.
assert(isequal(size(x),size(y)));
ber = (mean((real(x)>0) ~= (real(y)>0)) + mean((imag(x)>0) ~= (imag(y)>0)))/2;
evm = 100*norm(x-y)/norm(x);
end
