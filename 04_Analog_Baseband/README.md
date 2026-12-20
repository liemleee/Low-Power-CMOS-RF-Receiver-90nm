# Lọc và khuếch đại băng gốc

[← Tổng quan khóa luận](../README.md)

## Mỗi nhánh I và Q

```mermaid
flowchart LR
  M[Mixer] --> F[LPF] --> G[PGA] --> B[Driver] --> A[ADC]
```

LPF hạn chế nhiễu ngoài kênh và tín hiệu có thể gập phổ khi lấy mẫu. Mốc băng thông 1 MHz cần đi kèm yêu cầu độ phẳng dải thông và suy hao dải chắn để chọn bậc lọc. Với một cực RC, $f_c=1/(2\pi RC)$. Có thể bắt đầu bằng Active-RC dùng OTA vi sai và CMFB để giữ mức common-mode.

PGA chọn độ lợi theo mã số, VGA điều chỉnh liên tục. Tăng độ lợi khi tín hiệu yếu và giảm khi đầu vào gần bão hòa. Driver phải nạp được tụ lấy mẫu trong thời gian acquisition. Chỉ thêm tầng đệm riêng khi PGA không đáp ứng tải.

Quét tần số và mã gain trên cả hai nhánh. Đo sai lệch pha, biên độ, offset DC, nhiễu tích phân và méo. Nếu cần khử DC, kiểm tra cả mức suy hao của tín hiệu hữu ích gần 0 Hz.
