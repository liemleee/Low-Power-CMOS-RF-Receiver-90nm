# Phối hợp trở kháng, LNA và mixer

[← Tổng quan khóa luận](../README.md)

## Đường thu cao tần

```mermaid
flowchart TD
  P[Port 50 Ω] --> M[Matching LC] --> L[LNA]
  L --> I[Mixer I]
  L --> Q[Mixer Q]
  A[LO 0°] --> I
  B[LO 90°] --> Q
```

Mạng LC giảm phản xạ. Với $\Gamma=(Z_{in}-Z_0)/(Z_{in}+Z_0)$, S11 bằng −10 dB tương ứng 10% công suất tới bị phản xạ. Cần cân bằng phối hợp công suất với nhiễu và băng thông.

LNA khuếch đại trước khi hạ tần. Theo Friis, $F_{tot}=F_1+(F_2-1)/G_1+\cdots$ với hệ số nhiễu và độ lợi công suất ở dạng tuyến tính trong điều kiện phối hợp phù hợp. Gain tầng đầu giảm đóng góp nhiễu các tầng sau nhưng làm giảm khoảng dự phòng khi có tín hiệu mạnh.

Mixer chuyển phổ nhờ LO. So sánh mixer thụ động và Gilbert theo độ lợi chuyển đổi, nhiễu, tuyến tính, tải và công suất kích LO.

## Kiểm chứng trên SpectreRF

- LNA với SP và noise. Đo S11, S21, NF và ổn định trên dải rộng. Xác định rõ tải khi ghép mixer.
- Mixer với LO lớn tuần hoàn. Dùng PSS/PAC và PNoise khi có hỗ trợ, ghi rõ quy ước NF một hay hai dải biên.
- Quét công suất một tone để tìm P1dB. Dùng hai tone trong vùng tuyến tính để ước tính IIP3 từ thành phần cơ bản và xuyên điều chế bậc ba.
