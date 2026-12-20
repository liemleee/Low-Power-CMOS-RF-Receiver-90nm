# Mô phỏng bộ thu Zero-IF 2,4 GHz

[← Kho khóa luận](../README.md) · [Cấu hình](rx_config.m) · [Chạy cả bộ](run_all.m)

Tải kho về máy, mở thư mục gốc trong MATLAB, chạy hai lệnh sau. Các hàm dùng MATLAB cơ bản. Mỗi bài tạo một cửa sổ đồ thị riêng.

```matlab
cd 11_MATLAB
run_all
```

Để chạy riêng, gõ tên hàm không kèm đuôi .m, ví dụ `SAR_ADC_Behavioral`. Nên bắt đầu với ba bài đầu để kiểm tra ngân sách trước khi chọn kích thước transistor.

| Bài | Hàm | Cách đọc kết quả |
|---|---|---|
| 01 | [Ideal_RF_Receiver](Ideal_RF_Receiver.m) | QPSK xung chữ nhật, IF minh họa 2 MHz, trộn và lấy trung bình từng ký hiệu. Kiểm tra BER bằng 0 và bốn điểm chòm sao. |
| 02 | [Receiver_Gain_Budget](Receiver_Gain_Budget.m) | So mức RMS sau từng lựa chọn PGA với đường giới hạn sin toàn thang. |
| 03 | [Noise_Figure_Sensitivity](Noise_Figure_Sensitivity.m) | Quét gain và NF của LNA theo Friis. Độ nhạy nhiệt phụ thuộc băng thông nhiễu và SNR yêu cầu. |
| 04 | [RF_Nonidealities](RF_Nonidealities.m) | Tách từng sai lệch gain, pha, DC và tần số. EVM có thể tăng trước khi quyết định bit sai. |
| 05 | [Analog_Baseband](Analog_Baseband.m) | So đáp ứng biên độ Butterworth tương tự bậc 2–5, mặc định −3 dB ở 1 MHz. |
| 06 | [SAR_ADC_Behavioral](SAR_ADC_Behavioral.m) | So ADC lý tưởng với sai lệch tụ, offset và nhiễu. FFT dùng 997 chu kỳ trên 16384 mẫu. Ramp 64 mẫu/mã cho DNL và INL tích lũy, gồm cả sai số biên. |
| 07 | [LDO_Supply_Noise](LDO_Supply_Noise.m) | Quét ripple đỉnh với ba mức suy giảm tương đương giả định. Cần thay bằng đặc tính ghép nguồn thực khi có dữ liệu. |
| 08 | [Full_Receiver_Verification](Full_Receiver_Verification.m) | So BER và EVM theo Pin ở tốc độ ký hiệu với đồng bộ lý tưởng, AWGN quy đổi đầu vào, lỗi I/Q và ADC có giới hạn toàn thang. |

## Kiểm tra nhanh

Với cấu hình mặc định, đối chiếu lý thuyết và tính độc lập cho khoảng 22,36 mV RMS tại −90 dBm với gain 70 dB, NF 3,65 dB, ngưỡng nhiệt −97,34 dBm ở SNR 10 dB và SNDR ADC lý tưởng 61,85 dB. Đây là mốc kiểm tra mô hình. Độ nhạy thực cần ngưỡng BER và điều kiện đo cụ thể.

## Nhập dữ liệu từ Cadence

Tạo `cadence.csv` cạnh hàm bài 08, dòng đầu như sau.

```csv
stage,gain_dB,nf_dB,iq_dB,phase_deg,offset_mV
```

Thêm một dòng cho mỗi trường hợp Schematic hoặc PEX. Điền lần lượt tên, gain toàn đường thu, NF tổng, sai lệch gain Q so với I, sai lệch pha Q và offset chung hai ADC. Dùng dấu chấm thập phân. Khi thiếu tệp, chỉ có Ideal và Illustrative. Kiểm tra quyền chia sẻ trước khi đưa số liệu lên kho công khai.

## Phạm vi mô hình

- 2,4 GHz là tần số trung tâm danh định. Fs 10 MS/s dành cho băng gốc. Bài 01 dùng IF quy đổi, cần số mẫu nguyên trên mỗi ký hiệu và IF dưới Nyquist.
- Bài 08 là mô hình tương đương, dùng gain cố định và cùng trở kháng quy chiếu. Chưa ghép đáp ứng lọc theo thời gian, AGC, nhiễu pha, méo RF, fading hay công suất transistor. BER bằng 0 trên bản ghi hữu hạn chỉ có nghĩa chưa quan sát lỗi.
- Bài 06 dùng trọng số CDAC quy đổi LSB, chưa tính năng lượng chuyển mạch hoặc settling. Bài 07 chưa thay thế phép đo PSRR của LDO.
- Kiểm tra cú pháp bằng MISS_HIT và đối chiếu số học độc lập. Chưa chạy trên MATLAB.

## Kiểm tra quy ước I/Q

Chạy [iq_demo.m](iq_demo.m) trong MATLAB. Mô hình dùng bao phức sau hạ tần lý tưởng tại Fs = 10 MS/s. Với LO 2,4 GHz, hai lần thử RF ở 2400,25 và 2399,75 MHz phải tạo đỉnh lần lượt tại +250 và −250 kHz. Thử đổi dấu Q để quan sát đỉnh đảo phía.

Đây là mô hình băng gốc. Chưa xét nhiễu, lượng tử hóa ADC hoặc đáp ứng linh kiện.
