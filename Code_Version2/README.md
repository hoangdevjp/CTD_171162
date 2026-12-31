# V2 · Sinh RV32IM trực tiếp với giá trị tạm trong bộ nhớ

Mở [parser.c](parser.c) và theo dõi `assignment → expression → term → factor`. Mỗi lời gọi trả về một `Value` cho biết kết quả đang nằm ở đâu. Khi toán hạng phải đã sẵn sàng, `binary` phát lệnh tính toán. `store` ghi vào biến đích.

Trong [riscv.c](riscv.c), `reserve` tìm một ô trống theo số hiệu. Ví dụ `x` nằm tại `16(s0)`. Hai ô `20(s0)` và `24(s0)` chứa giá trị vừa đọc và hằng 1. Khi cộng xong, bộ dịch tái sử dụng ô đầu tiên. Các ô được giải phóng theo thời điểm dùng xong từng giá trị.

V2 đã biết đích của phép gán là `16(s0)`, nên có thể ghi trực tiếp bằng `sw t5, 16(s0)`. V1 còn phải khôi phục địa chỉ từ một ô riêng. V2 vẫn đọc ghi nhiều lần, vì vậy V3 thay đổi nơi giữ giá trị tạm.

Đối chiếu [mã sinh ra](asm/increment.s) và [đoạn phép gán riêng](../results/increment.txt).

## Chạy từ thư mục Code_Version2 trong PowerShell

~~~powershell
gcc -std=c11 -O2 -Wall -Wextra *.c -o kplc.exe
.\kplc.exe ../tests/increment.kpl demo.s -dump
'5' | java "-Djava.util.logging.config.file=../tools/logging.properties" -jar ../tools/rars1_6.jar nc me demo.s
~~~

Kết quả cần thấy là 6. Xem [hướng dẫn chung](../README.md) để so sánh cả bốn bản.
