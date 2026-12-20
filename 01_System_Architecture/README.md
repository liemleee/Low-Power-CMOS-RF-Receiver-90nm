# Kiến trúc Zero-IF và nguyên lý I/Q

[← Tổng quan khóa luận](../README.md)

## Từ anten đến hai chuỗi mẫu

Anten biến sóng điện từ thành điện áp RF. Bộ lọc thông dải giảm tín hiệu ngoài băng trước khi chúng gây quá tải LNA. Mạng phối hợp biến đổi trở kháng đầu vào về gần 50 Ω tại tần số thu. Trong testbench ban đầu dùng port 50 Ω thay anten.

Kiến trúc Zero-IF đặt LO tại tâm kênh. Với tín hiệu thực $r(t)=I(t)\cos(2\pi f_ct)-Q(t)\sin(2\pi f_ct)$, nhân lần lượt với cos và âm sin cùng tần số rồi lọc thông thấp cho $I/2$ và $Q/2$ trong mô hình lý tưởng. Hai nhánh giữ thông tin pha và phân biệt hai phía của LO. Đổi dấu nhánh Q sẽ đảo chiều quay của tín hiệu phức.

## Ví dụ kiểm tra

Với LO 2400 MHz và tone RF 2400,25 MHz, mixer lý tưởng tạo 250 kHz và 4800,25 MHz. LPF giữ 250 kHz. Thử lại ở 2399,75 MHz. Phổ phức I + jQ phải chuyển từ +250 kHz sang −250 kHz. Nếu chỉ xét phổ biên độ của I, hai trường hợp trông giống nhau.

## Ước tính độ lợi

−80 dBm trên tải phối hợp 50 Ω tương ứng 22,36 µV RMS. Giả sử độ lợi điện áp hiệu dụng trên một nhánh lần lượt là 20 dB, 10 dB và 40 dB cho LNA, mixer và PGA, bỏ qua suy hao lọc. Tổng 70 dB cho khoảng 70,7 mV RMS. Khi lập ngân sách thực, quy đổi thống nhất điện áp vi sai, công suất, tải và độ lợi chuyển đổi. Kiểm tra cả trường hợp tín hiệu mạnh gây bão hòa.

Các rủi ro chính của Zero-IF gồm tự trộn LO tạo offset DC, nhiễu 1/f gần DC và sai lệch biên độ hoặc pha giữa hai nhánh.
