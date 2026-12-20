% Ideal complex envelope after quadrature mixing and low-pass filtering
Fs = 10e6;
N = 4000;
t = (0:N-1)/Fs;
f = (-N/2:N/2-1)*Fs/N;
offsets = [250e3 -250e3];
figure;
for k = 1:numel(offsets)
    phi = 2*pi*offsets(k)*t;
    I = 0.5*cos(phi);
    Q = 0.5*sin(phi);
    spectrum = abs(fftshift(fft(I + 1j*Q)))/N;
    [~, idx] = max(spectrum);
    fprintf('Expected %g kHz, detected %g kHz\n', offsets(k)/1e3, f(idx)/1e3);
    assert(abs(f(idx)-offsets(k)) < Fs/(2*N), 'Check Q polarity');
    subplot(2,1,k);
    plot(f/1e3,spectrum);
    xlim([-500 500]);
    grid on;
    xlabel('Frequency (kHz)');
    ylabel('Magnitude');
    title(sprintf('RF minus LO = %g kHz',offsets(k)/1e3));
end
