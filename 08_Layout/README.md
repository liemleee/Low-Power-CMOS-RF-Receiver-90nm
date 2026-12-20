# Bố trí mạch và kiểm tra vật lý

[← Tổng quan khóa luận](../README.md)

## Kế hoạch layout

1. Xác nhận PDK có model RF, tụ và bộ quy tắc DRC, LVS, PEX phù hợp. Chốt kích thước pad và phạm vi mạch cần trích xuất.
2. Đặt đường I/Q đối xứng, giảm giao cắt giữa LO, clock và đầu vào LNA. Kiểm tra đường dòng hồi tiếp nguồn.
3. Dùng tụ đơn vị đồng hướng cho CDAC. Cân nhắc common-centroid và dummy, cân bằng ký sinh đường đi đến comparator.
4. Kiểm tra DRC cho hình học và LVS cho kết nối, loại linh kiện và kích thước. Lưu tóm tắt lỗi còn lại cùng phiên bản thiết kế.
5. Trích xuất RC. Với cuộn cảm RF, kiểm tra phạm vi mô hình điện từ để tránh tính ký sinh hai lần.

Chỉ lưu ảnh và báo cáo được phép chia sẻ. Không đưa PDK, model nhà sản xuất, khóa bản quyền hoặc bộ quy tắc công nghệ vào Git.
