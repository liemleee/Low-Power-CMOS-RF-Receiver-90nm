# Low-Power CMOS RF Receiver · 90 nm

**Design and Post-Layout Verification of a Low-Power CMOS RF Receiver with Integrated Analog Baseband and SAR ADC**

Thiết kế và kiểm chứng hậu layout bộ thu RF CMOS công suất thấp tích hợp khối băng gốc tương tự và SAR ADC.

**Giai đoạn đề cương** · Cadence Virtuoso · Spectre / SpectreRF · CMOS 90 nm

Bộ thu chuyển tín hiệu yếu quanh 2,4 GHz thành hai chuỗi mẫu số I và Q. Mục tiêu nghiên cứu là đánh giá mức tiêu thụ công suất và ảnh hưởng của ký sinh lên chất lượng tín hiệu từ đầu vào RF đến đầu ra ADC. Kho hiện có tài liệu và mô hình MATLAB minh họa. Chưa có dữ liệu đo hay kết quả mô phỏng transistor.

## Sơ đồ khối tổng thể

```mermaid
flowchart TD
  ANT[Anten hoặc port 50 Ω] --> FIL[Lọc RF và matching]
  subgraph RF[RF front-end]
    LNA[LNA] --> MI[Mixer I]
    LNA --> MQ[Mixer Q]
  end
  FIL --> LNA
  LO[LO vuông pha] -->|0°| MI
  LO -->|90°| MQ
  subgraph BB[Analog baseband]
    FI[LPF I] --> GI[PGA I]
    FQ[LPF Q] --> GQ[PGA Q]
  end
  MI --> FI
  MQ --> FQ
  subgraph ADC[Số hóa đồng bộ]
    AI[SAR ADC I]
    AQ[SAR ADC Q]
  end
  GI --> AI
  GQ --> AQ
  AI --> DSP[Dữ liệu I/Q cho DSP]
  AQ --> DSP
  PM[Bandgap, LDO và bias] -.-> RF
  PM -.-> BB
  PM -.-> ADC
  PM --> REF[Buffer VREF]
  REF -.-> ADC
  CLK[Clock lấy mẫu] --> ADC
  style RF fill:#dbeafe,stroke:#2563eb,color:#172554
  style BB fill:#dcfce7,stroke:#16a34a,color:#14532d
  style ADC fill:#f3e8ff,stroke:#9333ea,color:#581c87
```

Đường nét đứt biểu diễn nguồn, phân cực và tham chiếu. LNA nâng mức tín hiệu yếu. Hai mixer dùng LO lệch 90° để giữ thông tin biên độ và pha. LPF chọn kênh, PGA chỉnh mức tín hiệu trước khi hai ADC lấy mẫu đồng bộ. DSP cần giải điều chế để khôi phục bit phát.

## Mục tiêu sơ bộ

| Đại lượng | Giá trị dự kiến |
|---|---|
| Kiến trúc | Zero-IF I/Q, tâm kênh 2,4 GHz |
| Nguồn | 1,2 V nếu PDK và headroom cho phép |
| LNA | Gain 15–20 dB, NF < 3 dB, S11 < −10 dB |
| Mixer | Độ lợi chuyển đổi 0–10 dB |
| Băng gốc mỗi nhánh | Băng thông 1 MHz, gain PGA 0–40 dB |
| SAR ADC mỗi nhánh | 10 bit, 5–10 MS/s, ENOB ≥ 8,5 bit, < 1 mW |
| Công suất bộ thu | < 15 mW cho đường thu hai nhánh và nguồn phụ trợ, chưa tính PLL và DSP |

Cần chốt PDK, độ nhạy, mức nhiễu kênh lân cận và toàn thang ADC trước khi khóa thông số. Ban đầu dùng LO và clock lý tưởng. PLL và giải điều chế số là phần mở rộng.

## Hướng dẫn đọc

- [01 · Kiến trúc Zero-IF và nguyên lý I/Q](01_System_Architecture/README.md)
- [02 · Bandgap, LDO, phân cực và VREF](02_Power_Management/README.md)
- [03 · SAR ADC 10 bit](03_SAR_ADC/README.md)
- [04 · Lọc và khuếch đại băng gốc](04_Analog_Baseband/README.md)
- [05 · Phối hợp trở kháng, LNA và mixer](05_RF_Frontend/README.md)
- [06 · LO vuông pha và phương án PLL](06_Frequency_Synthesizer/README.md)
- [07 · Tích hợp và kiểm tra giao diện](07_System_Integration/README.md)
- [08 · Bố trí mạch và kiểm tra vật lý](08_Layout/README.md)
- [09 · Kiểm chứng hậu layout](09_Post_Layout_Verification/README.md)
- [10 · Tài liệu nghiên cứu SAR ADC](10_Research_Papers/README.md)
- [11 · Mô hình MATLAB](11_MATLAB/README.md)
- [12 · Đề cương và nhật ký khóa luận](12_Documentation/README.md)

## Lộ trình

- [x] Đề xuất kiến trúc và lập kế hoạch kiểm chứng.
- [ ] Kiểm tra khả năng tái sử dụng [Op-Amp](https://github.com/liemleee/two-stage-cmos-opamp-gpdk090), [Bandgap](https://github.com/liemleee/bandgap_reference) và [LDO](https://github.com/liemleee/Design-LDO-).
- [ ] Thiết kế comparator, CDAC, logic SAR và kiểm chứng một ADC trước khi nhân đôi cho I/Q.
- [ ] Ghép LPF, PGA và ADC, kiểm tra tải động và độ méo.
- [ ] Hoàn thiện LNA và mixer, tích hợp hai nhánh, đối chiếu với mô hình băng gốc.
- [ ] Thực hiện DRC, LVS, PEX và so sánh trước/sau layout ở cùng điều kiện.

**Quản lý dữ liệu** — Kiểm tra quyền chia sẻ từng tệp trước khi commit. Giữ PDK, model công nghệ và giấy phép Cadence ngoài kho.
