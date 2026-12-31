# V3 · Tính biểu thức bằng thanh ghi tạm

Trong [riscv.c](riscv.c), tìm `reserve`, `readValue`, `binary`, `branchFalse` và `preserveLive`.

- Bốn giá trị tạm có thể cùng nằm trong `t0–t3`. Khi thiếu thanh ghi, giá trị tiếp theo có ô riêng trong khung hàm. Trước một lệnh gọi, bộ dịch lưu những thanh ghi tạm vẫn còn cần dùng và khôi phục sau khi trở về.
- Hằng trong biểu thức được giữ dưới dạng số. Bộ dịch tính trước các biểu thức hằng hợp lệ, dùng `addi` khi số vừa trường tức thời và dùng `slli` khi nhân với lũy thừa dương của 2.
- So sánh trong điều kiện dùng nhánh trực tiếp, có phương án nhảy xa cho thân hàm lớn.

Trong [fold.kpl](../tests/fold.kpl), biểu thức `(x + 3 * 4) * 8 - (17 - 5) / 3` trở thành cộng 12, dịch trái 3 bit và trừ 4. Xem [fold.s](asm/fold.s). Biến x vẫn thường trú trong bộ nhớ. Với [increment.s](asm/increment.s), `lw` đọc x, `addi` chỉ sửa thanh ghi và `sw` mới ghi x trở lại.

## Chạy từ thư mục Code_Version3 trong PowerShell

~~~powershell
gcc -std=c11 -O2 -Wall -Wextra *.c -o kplc.exe
.\kplc.exe ../tests/increment.kpl demo.s -dump
'5' | java "-Djava.util.logging.config.file=../tools/logging.properties" -jar ../tools/rars1_6.jar nc me demo.s
~~~

Kết quả cần thấy là 6. Xem [hướng dẫn chung](../README.md) để so sánh cả bốn bản.
