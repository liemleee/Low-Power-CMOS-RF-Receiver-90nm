# LO vuông pha và phương án PLL

[← Tổng quan khóa luận](../README.md)

## Nguồn LO vuông pha

```mermaid
flowchart TD
  REF[Clock chuẩn] --> P[PFD] --> C[Charge pump] --> F[Lọc vòng] --> V[VCO]
  V --> N[Chia N] --> P
  V --> G[Tạo pha vuông góc]
  G --> I[LO I 0°]
  G --> Q[LO Q 90°]
```

Giai đoạn đầu dùng hai nguồn lý tưởng cùng tần số và lệch 90°. Kiểm tra dấu Q bằng một tone cao hơn LO. Quét sai lệch pha và biên độ để đánh giá ảnh phổ.

Nếu mở rộng sang PLL integer-N, PFD so pha chuẩn và tín hiệu hồi tiếp. Charge pump cùng bộ lọc tạo điện áp điều khiển VCO. Khi khóa, 40 MHz × 60 = 2,4 GHz tại VCO. Ví dụ giả sử bộ tạo pha giữ nguyên tần số. Nếu dùng bộ chia hai để tạo I/Q thì cần VCO 4,8 GHz và tính lại tỷ số chia. Đo thời gian khóa, nhiễu pha và công suất riêng.
