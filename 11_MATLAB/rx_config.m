function p = rx_config()
% Illustrative assumptions. Power gains use equal reference impedances.
p.fc = 2.4e9; p.fs = 10e6; p.rs = 1e6; p.bw = 2e6;
p.sps = p.fs/p.rs; p.symbols = 20000;
p.gain = [20 10 0 40]; % LNA, mixer, LPF, PGA (dB)
p.nf = [3 15 8 10]; % stage noise figures in dB
p.pin = -90; p.R = 50; p.bits = 10; p.span = 1; % Vpp per branch
p.snr = 10;
assert(p.sps == round(p.sps) && p.fs > p.bw);
end
