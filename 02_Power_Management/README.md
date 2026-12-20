# Bandgap, LDO, phân cực và VREF

[← Tổng quan khóa luận](../README.md)

## Ba đường cấp điện

```mermaid
flowchart TD
  VIN[Nguồn ngoài] --> LDO
  VIN --> BG[Bandgap]
  BG --> LDO
  BG --> B[Bias]
  BG --> R[Reference buffer]
  LDO --> A[RF và băng gốc]
  LDO --> D[SAR ADC]
  B -. Ibias .-> A
  R -. VREF .-> D
```

- **VDD** cấp năng lượng. LDO so sánh điện áp hồi tiếp với chuẩn và điều khiển transistor công suất để giữ đầu ra ổn định khi tải thay đổi.
- **Ibias** đặt điểm làm việc của LNA, mixer và OTA. Kiểm tra khoảng điện áp để các nguồn dòng duy trì đúng chế độ.
- **VREF** xác định thang chuyển đổi ADC. Bandgap tạo chuẩn ổn định theo nhiệt độ. Buffer phải cấp dòng nạp cho CDAC và phục hồi trước lần so sánh tiếp theo.

## Thử nghiệm

Đo dropout, PSRR theo tần số, ổn định vòng lặp, đáp ứng bước tải và khởi động. So sánh SNDR của ADC khi dùng nguồn lý tưởng và khi dùng LDO với cùng đầu vào, clock và VREF. Sau đó thay riêng buffer tham chiếu để tách hai nguyên nhân sai số. Kiểm tra headroom và điện áp cho phép của PDK trước khi tái sử dụng mạch cũ.
