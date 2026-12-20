# Kiểm chứng hậu layout

[← Tổng quan khóa luận](../README.md)

## So sánh trước và sau layout

```mermaid
flowchart TD
  S[Schematic] --> A[Đo ban đầu]
  S --> L[Layout] --> V{DRC và LVS đạt?}
  V -->|Chưa| L
  V -->|Đạt| P[PEX] --> B[Đo lại cùng testbench]
  A --> C[So sánh với mục tiêu]
  B --> C
```

Giữ nguyên kích thích, tải, nhiệt độ, điện áp và cách tính. Chạy các corner PVT được PDK hỗ trợ. Monte Carlo dùng model thống kê hợp lệ, ghi số lần chạy, seed, tỷ lệ đạt và tiêu chí. Tách biến thiên quá trình khỏi mismatch khi có thể.

| Chỉ tiêu | Điều kiện cần ghi | Schematic | PEX |
|---|---|---|---|
| LNA NF, S11 | Tần số, trở kháng | — | — |
| Mixer gain, IIP3 | LO, mức RF, khoảng cách tone | — | — |
| LPF và PGA | Băng thông, mã gain, tải | — | — |
| ADC ENOB, DNL, INL | Fs, Fin, biên độ, số mẫu | — | — |
| Công suất | Các rail, thời gian lấy trung bình | — | — |

Dấu — nghĩa là chưa có kết quả. Nếu chỉ thay một khối bằng PEX, ghi rõ tên khối và các mô hình còn lại. Chỉ báo cáo hậu layout toàn hệ thống khi đã trích xuất cả liên kết giữa các khối.
