# SAR ADC 10 bit

[← Tổng quan khóa luận](../README.md)

## Một lần chuyển đổi

```mermaid
flowchart TD
  IN[Vin vi sai] --> SW[Khóa lấy mẫu] --> DAC[CDAC]
  DAC --> CMP[Comparator động] --> SAR[Thanh ghi SAR]
  SAR -->|Điều khiển tụ| DAC
  SAR --> OUT[Mã 10 bit]
  REF[VREFP và VREFN] --> DAC
  CLK[Clock] --> SAR
  SAR -->|Chốt quyết định| CMP
```

Trong pha lấy mẫu, tụ lưu điện tích tương ứng với đầu vào. Khi giữ mẫu, SAR thử từng bit từ MSB đến LSB. CDAC tạo mức thử bằng phân phối lại điện tích. Comparator xác định dấu sai lệch để SAR giữ hoặc xóa bit. Cần đủ thời gian cho CDAC ổn định trước mỗi quyết định.

Ví dụ đơn cực lý tưởng 0–1 V, 10 bit có 1024 mức và 1 LSB ≈ 0,977 mV. Với Vin = 0,625 V, các mức thử đầu là 0,5 V, 0,75 V và 0,625 V. Nếu giữ bit khi đầu vào bằng mức thử, mã cuối là 640, tức `1010000000`. Khi chuyển sang vi sai phải xác định lại toàn thang và cách mã hóa.

## Thứ tự triển khai sau LDO

1. Đo offset, trễ và kickback của comparator StrongARM hoặc double-tail.
2. Kiểm tra sai số lấy mẫu và thời gian ổn định của CDAC với nguồn tham chiếu có trở kháng hữu hạn.
3. Ghép logic SAR đồng bộ. Ở 10 MS/s, 100 ns phải chứa cả lấy mẫu, 10 quyết định và xuất mã.
4. So sánh chuyển mạch thông thường và monotonic tại cùng toàn thang, tốc độ, tải và điều kiện nhiễu. Ghi năng lượng CDAC, công suất toàn ADC và biến thiên common-mode.
5. Đo DNL, INL bằng histogram với ramp tuyến tính. Dùng sin lấy mẫu đồng bộ để đo SNDR, SFDR và ENOB. Với sin gần toàn thang, ENOB ≈ (SNDR tính bằng dB − 1,76)/6,02.
