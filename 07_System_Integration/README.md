# Tích hợp và kiểm tra giao diện

[← Tổng quan khóa luận](../README.md)

## Ghép mạch theo từng cặp

| Giao diện | Cần xác nhận |
|---|---|
| LNA → mixer | Trở kháng tải khi LO chuyển mạch, swing và điểm phân cực |
| Mixer → LPF | Dạng dòng hay áp, common-mode, offset DC |
| PGA → ADC | Toàn thang vi sai, tải tụ, thời gian nạp và kickback |
| Nguồn → ADC | Ripple VDD, sụt VREF khi đổi mã và thời gian phục hồi |
| ADC I/Q → DSP | Clock chung, độ trễ, thứ tự bit và quy ước dấu Q |

Bắt đầu với nguồn và LO lý tưởng. Đưa lần lượt tone lệch ±250 kHz vào cổng RF rồi so phổ I + jQ với ví dụ MATLAB. Thử tín hiệu yếu, tín hiệu gần nén và tín hiệu có kênh lân cận. Thay từng mô hình bằng schematic rồi bằng mạch trích xuất để định vị nguyên nhân biến đổi SNDR.

Đầu ra là hai chuỗi mẫu đồng bộ. Muốn thu lại bit QPSK còn cần đồng bộ thời gian, hiệu chỉnh pha và quyết định ký hiệu trong DSP.
