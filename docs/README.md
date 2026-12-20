# Lộ trình khóa luận · CMOS 90 nm

[Kho dự án](https://github.com/liemleee/Low-Power-CMOS-RF-Receiver-90nm) · [Chỉnh sửa tiến độ](https://github.com/liemleee/Low-Power-CMOS-RF-Receiver-90nm/edit/main/docs/README.md)

Mỗi ô là một đầu việc có cùng trọng số. Đánh dấu `[x]` khi có kết quả kiểm chứng, giữ `[ ]` nếu chưa xong rồi chọn **Commit changes**. Trang web tính tỷ lệ theo số ô đã đánh dấu, không ước lượng thời gian còn lại. Mốc đầu tiên còn ô trống là việc ưu tiên tiếp theo.

## 01 · Kiến trúc hệ thống

[Tài liệu khối](https://github.com/liemleee/Low-Power-CMOS-RF-Receiver-90nm/blob/main/01_System_Architecture/README.md)

- [x] Chọn Zero-IF và vẽ đường tín hiệu I/Q
- [x] Lập kế hoạch kiểm chứng trước và sau layout

## 02 · Nguồn và phân cực

[Tài liệu khối](https://github.com/liemleee/Low-Power-CMOS-RF-Receiver-90nm/blob/main/02_Power_Management/README.md)

- [ ] Xác nhận PDK, VDD và ngân sách dòng từng khối
- [ ] Kiểm tra LDO với tải dự kiến, đo PSRR, dropout và ổn định
- [ ] Kiểm tra VREF và dòng bias khi ADC chuyển mã

## 03 · Ngân sách bộ thu

[Tài liệu khối](https://github.com/liemleee/Low-Power-CMOS-RF-Receiver-90nm/blob/main/01_System_Architecture/README.md)

- [ ] Chốt độ nhạy, băng thông và điều kiện SNR hoặc BER
- [ ] Phân bổ gain, nhiễu và tuyến tính từ anten đến ADC
- [ ] Chốt toàn thang ADC, common-mode và công suất từng khối

## 04 · SAR ADC 10 bit

[Tài liệu khối](https://github.com/liemleee/Low-Power-CMOS-RF-Receiver-90nm/blob/main/03_SAR_ADC/README.md)

- [ ] Đo offset, kickback và trễ comparator
- [ ] Kiểm tra lấy mẫu, CDAC và logic SAR
- [ ] Đo ENOB, SNDR, DNL, INL và công suất ở 10 MS/s

## 05 · Băng gốc tương tự

[Tài liệu khối](https://github.com/liemleee/Low-Power-CMOS-RF-Receiver-90nm/blob/main/04_Analog_Baseband/README.md)

- [ ] Đo đáp ứng LPF và các mức gain PGA
- [ ] Kiểm tra thời gian ổn định khi lái tải ADC

## 06 · LNA và mixer I/Q

[Tài liệu khối](https://github.com/liemleee/Low-Power-CMOS-RF-Receiver-90nm/blob/main/05_RF_Frontend/README.md)

- [ ] Đo matching, NF, gain và ổn định LNA
- [ ] Đo độ lợi chuyển đổi, nén và IIP3 của mixer với LO lý tưởng

## 07 · Tích hợp hai nhánh

[Tài liệu khối](https://github.com/liemleee/Low-Power-CMOS-RF-Receiver-90nm/blob/main/07_System_Integration/README.md)

- [ ] Kiểm tra hai tone lệch LO ±250 kHz bằng MATLAB
- [ ] Đối chiếu phổ I/Q với Cadence, kiểm tra sai pha và lệch gain
- [ ] Đo độ nhạy và tổng công suất, ghi rõ phạm vi tính

## 08 · Layout và trích xuất

[Tài liệu khối](https://github.com/liemleee/Low-Power-CMOS-RF-Receiver-90nm/blob/main/08_Layout/README.md)

- [ ] Bố trí đối xứng I/Q, kiểm tra matching CDAC và đường hồi dòng
- [ ] Hoàn tất DRC, LVS và trích xuất ký sinh RC

## 09 · Kiểm chứng hậu layout

[Tài liệu khối](https://github.com/liemleee/Low-Power-CMOS-RF-Receiver-90nm/blob/main/09_Post_Layout_Verification/README.md)

- [ ] So sánh schematic và PEX trên cùng testbench
- [ ] Chạy PVT và Monte Carlo nếu PDK hỗ trợ, ghi tỷ lệ đạt

## 10 · Báo cáo và bảo vệ

[Tài liệu khối](https://github.com/liemleee/Low-Power-CMOS-RF-Receiver-90nm/blob/main/12_Documentation/README.md)

- [ ] Tổng hợp mục tiêu, kết quả, sai lệch và giới hạn
- [ ] Hoàn thiện báo cáo, slide và kịch bản demo
