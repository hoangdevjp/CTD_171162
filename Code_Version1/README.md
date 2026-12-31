# V1 · Dịch từng lệnh ngăn xếp sang RV32IM

V1 là mốc đối chứng theo cách 1 của Sơn. Đây là bản duy nhất sinh mã ngăn xếp. Bộ dịch gốc tạo `CodeBlock` trong bộ nhớ. V1 đọc từng lệnh rồi ghi hợp ngữ RISC-V ra tệp. Khi chạy tệp `.s`, RARS chỉ thực thi các lệnh RISC-V.

1. Xem [parser.c](parser.c), tìm `compileAssignSt` và `compileFactor`.
2. Theo các hàm `genLA`, `genLV`, `genLC`, `genAD`, `genST` trong [codegen.c](codegen.c).
3. [layout.c](layout.c) xác định vị trí từng thân hàm. Trong [riscv.c](riscv.c), `body` duyệt các mã lệnh, `readOp` và `writeOp` đọc và ghi từng ô toán hạng.

`x := x + 1` tạo `LA 0,4 → LV 0,4 → LC 1 → AD → ST`. Lệnh đầu lấy địa chỉ đích. Lệnh thứ hai lấy giá trị hiện tại. Ba lệnh sau đưa hằng 1 vào, cộng, rồi ghi kết quả theo địa chỉ đã lưu. Xem [13 lệnh thực tế](../results/increment.txt).

## Chạy từ thư mục Code_Version1 trong PowerShell

~~~powershell
gcc -std=c11 -O2 -Wall -Wextra *.c -o kplc.exe
.\kplc.exe ../tests/increment.kpl demo.s -ir -dump
'5' | java "-Djava.util.logging.config.file=../tools/logging.properties" -jar ../tools/rars1_6.jar nc me demo.s
~~~

Kết quả cần thấy là 6. Xem [hướng dẫn chung](../README.md) để so sánh cả bốn bản.
