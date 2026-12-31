# V4 · Cây cú pháp (AST), Mã ba địa chỉ (TAC) và Phân tích thời gian sống

Phiên bản V4 xây dựng đầy đủ quy trình biên dịch hiện đại gồm 5 bước, giữ nguyên phần phân tích từ vựng và ngữ nghĩa của KPL:

1. **`parser.c` + `ast.c/h`**: Đọc mã nguồn KPL một lượt, kiểm tra cú pháp/ngữ nghĩa và dựng **Cây cú pháp trừu tượng (AST)**. Trong lúc dựng cây, `astMarkAccess` đánh dấu các biến bắt buộc nằm ở bộ nhớ (*escape analysis*): mảng, biến truyền tham biến `VAR` và biến bị thủ tục lồng truy cập.
2. **`ir.c/h`**: Hạ cây AST xuống **Mã ba địa chỉ (Three-Address Code / TAC)** với các thanh ghi ảo (`v0.X`, `v1.I`, `v2.P`, `v3`...), đồng thời gộp hằng và đảo điều kiện nhánh trực tiếp.
3. **`regalloc.c/h`**:
   - Loại bỏ thủ tục không được gọi (`markReachable`) và lan truyền nhu cầu liên kết tĩnh (`propagateStaticLinks`).
   - Chạy **phân tích thời gian sống ngược** (*backward dataflow liveness analysis*) trên đồ thị dòng điều khiển (CFG) của từng hàm.
   - Dựng **đồ thị xung đột** (*interference graph*) và **tô màu chọn thanh ghi ưu tiên**: giá trị sống qua lời gọi hàm vào `s1–s11`, giá trị tạm ngắn hạn vào `t0–t3`, hàm lá giữ tham số và kết quả trực tiếp trên `a0–a7` (tự động gộp `a0` nếu không xung đột) và bỏ khung hoàn toàn (`frame 0 bytes`).
4. **`riscv.c/h` + `emit.c`**: Dịch từng dòng TAC đã gán thanh ghi sang hợp ngữ **RV32IM** chạy trên RARS 1.6 (dùng `addi`, `slli`, rẽ nhánh trực tiếp `blt`/`bge`/`beq`/`bne` và kiểm tra chia 0).

## Chạy từ thư mục Code_Version4 trong PowerShell

~~~powershell
gcc -std=c11 -O2 -Wall -Wextra *.c -o kplc.exe
.\kplc.exe ../tests/tich.kpl tich.s -ast -ir -dump
'5' | java "-Djava.util.logging.config.file=../tools/logging.properties" -jar ../tools/rars1_6.jar nc me ic tich.s
~~~

- `-ast`: in cây cú pháp trừu tượng.
- `-ir`: in mã ba địa chỉ và bảng cấp phát thanh ghi.
- `-dump`: in hợp ngữ RISC-V vừa sinh ra màn hình.

Kết quả chạy với `5` là `120`. Xem [hướng dẫn chung](../README.md) để so sánh cả bốn phiên bản.
