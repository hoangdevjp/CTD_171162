# Trình biên dịch KPL sang RISC-V (RV32IM)

Đỗ Khắc Hoàng · 20235721 · IT3323 · Lớp 171162

**V4** đọc tệp KPL một lượt, dựng cây cú pháp trừu tượng (AST), tạo mã ba địa chỉ (TAC), phân tích thời gian sống để cấp thanh ghi rồi sinh hợp ngữ RISC-V. RARS 1.6 hợp dịch và chạy tệp `.s` vừa tạo.

V4 có biểu diễn trung gian AST và TAC, **không qua mã máy ngăn xếp**. V1 dùng mã ngăn xếp để đối chứng. V2 và V3 phát hợp ngữ trực tiếp trong lượt phân tích KPL thứ hai.

## 1. Chạy nhanh V4 trên Windows

Mở PowerShell tại thư mục `KPL_Direct` chứa README này. Nếu đang ở thư mục gốc `CT_Dich_Lab`, chạy `Set-Location .\KPL_Direct` trước. Nếu dùng bản ZIP, hãy giải nén trước khi chạy.

Cần GCC hỗ trợ C11, Python 3.10 trở lên cho các công cụ tự động và Java 8 trở lên để chạy RARS. Dự án có sẵn [RARS 1.6](tools/rars1_6.jar). Các script Python chỉ dùng thư viện chuẩn.

~~~powershell
gcc --version
python --version
java -version
~~~

### Bước 1. Tạo trình biên dịch

~~~powershell
python tools/build.py 4
~~~

Khi thấy `V4 OK`, GCC đã biên dịch mã C thành `Code_Version4\kplc.exe`. Chỉ cần làm lại bước này khi sửa mã nguồn trình dịch.

Nếu không dùng Python, có thể thay bước trên bằng lệnh GCC sau.

~~~powershell
Push-Location Code_Version4
gcc -std=c11 -O2 -Wall -Wextra *.c -o kplc.exe
Pop-Location
~~~

### Bước 2. Dịch chương trình KPL

~~~powershell
.\Code_Version4\kplc.exe tests/tich.kpl tich.s
~~~

Trình dịch đọc [tests/tich.kpl](tests/tich.kpl) và ghi `tich.s` vào thư mục hiện tại. Để dịch chương trình khác, thay đường dẫn nguồn và tên tệp đích. Tệp đích sẽ được ghi lại mỗi lần dịch.

### Bước 3. Chạy hợp ngữ bằng RARS

~~~powershell
'5' | java "-Djava.util.logging.config.file=tools/logging.properties" -jar tools/rars1_6.jar nc me ic tich.s
~~~

**Kết quả chương trình là `120`.** Với `n = 5`, vòng lặp bỏ qua hai lượt đầu rồi nhân `Tang(3) × Tang(4) × Tang(5) = 4 × 5 × 6`. Số `56` do tùy chọn `ic` in ra là số lệnh thực thi RARS đếm được. Bỏ `ic` nếu không cần thống kê.

Có thể đổi số trước dấu `|` để thử đầu vào khác mà không cần dịch lại.

| Đầu vào | Kết quả in ra | Số lệnh RARS đếm |
|---:|---:|---:|
| 2 | 1 | 23 |
| 4 | 20 | 45 |
| 5 | 120 | 56 |

**Chạy bằng giao diện RARS.** Dùng `java -jar tools/rars1_6.jar`, mở `tich.s` bằng **File → Open**, chọn **Run → Assemble** rồi **Run → Go**. Nhập `5` trong **Run I/O** và nhấn Enter. Để xem từng lệnh, dùng **Step** sau khi hợp dịch và theo dõi các thanh ghi ở thẻ **Execute**.

Trên Linux, dùng `python3 tools/build.py 4` và `./Code_Version4/kplc tests/tich.kpl tich.s`. Để truyền đầu vào cho RARS trong Bash, thay `'5' |` bằng `echo 5 |`.

## 2. Xem cách V4 sinh mã

Chạy lệnh sau để xem cả ba dạng biểu diễn của cùng chương trình.

~~~powershell
.\Code_Version4\kplc.exe tests/tich.kpl tich.s -ast -ir -dump
~~~

| Tùy chọn | Nội dung in ra | Điểm cần quan sát |
|---|---|---|
| `-ast` | Cây cú pháp trừu tượng | Nút `Assign` có đích `P` và vế phải `Binary(*)` chứa lời gọi `TANG`. |
| `-ir` | Mã ba địa chỉ và bảng cấp thanh ghi | Tìm `call TANG`, phép nhân và dòng `Registers` của main. |
| `-dump` | Hợp ngữ RV32IM | Tìm `jal`, `mul` và phần thân `P1_TANG`. |

Có thể dùng từng cờ riêng. Khi không có cờ, V4 vẫn ghi hợp ngữ vào tệp đích.

### Theo dõi câu gán `p := p * Tang(i)`

Trong TAC, `v3` giữ kết quả hàm. `v2.P` vừa là toán hạng cũ vừa là đích nhận tích mới.

~~~text
[ 6] v3 := call TANG(v1.I) [link 0]
[ 7] v2.P := v2.P * v3
-- Registers: v0.N->s3 v1.I->s1 v2.P->s2 v3->t0 (frame=0B)
~~~

Trong [hợp ngữ của Tich](Code_Version4/asm/tich.s), `s1` giữ i, `s2` giữ p và `s3` giữ n. Ở lượt i = 4, tích cũ bằng 4 do lượt trước đã nhân với Tang(3).

~~~asm
mv a0, s1
jal ra, P1_TANG
mv t0, a0
mul s2, s2, t0
~~~

`mv` chép i vào a0. `jal` lưu địa chỉ trở về trong ra và chuyển tới hàm Tang.

~~~asm
P1_TANG:
    addi a0, a0, 1
    ret
~~~

Tang trả 5 qua a0. Sau `ret`, main chép 5 vào t0 rồi nhân với 4 còn trong s2. Tích mới là 20. Chỉ số i trong s1 vẫn là 4 cho tới lệnh tăng biến đếm.

### Thứ tự đọc mã nguồn V4

Bắt đầu từ [main.c](Code_Version4/main.c) rồi lần theo bốn lời gọi chính.

| Hàm | Tệp | Công việc |
|---|---|---|
| `compile` | [parser.c](Code_Version4/parser.c), [ast.c](Code_Version4/ast.c) | Phân tích cú pháp, kiểm tra ngữ nghĩa, dựng AST và đánh dấu biến cần ô nhớ. |
| `irBuild` | [ir.c](Code_Version4/ir.c) | Chuyển AST thành TAC, tạo nhãn, gộp hằng và xác định nhánh khi điều kiện sai. |
| `regallocRun` | [regalloc.c](Code_Version4/regalloc.c) | Phân tích thời gian sống, dựng đồ thị xung đột và tô màu để chọn thanh ghi. Khi hết thanh ghi phù hợp, dùng ô tạm trong khung. |
| `riscvEmitProgram` | [riscv.c](Code_Version4/riscv.c), [emit.c](Code_Version4/emit.c) | Chọn lệnh RV32IM, tạo khung khi cần, xử lý lời gọi và ghi hợp ngữ. |

Một giá trị còn sống nếu có đường chạy tiếp theo cần đọc nó trước khi bị ghi đè. Trong Tich, p phải sống qua lời gọi Tang để dùng cho phép nhân. V4 ưu tiên thanh ghi được bảo toàn qua lời gọi cho các giá trị này.

## 3. Thử chương trình có tham biến

~~~powershell
.\Code_Version4\kplc.exe tests/swap.kpl swap.s
'3','7' | java "-Djava.util.logging.config.file=tools/logging.properties" -jar tools/rars1_6.jar nc me swap.s
~~~

[Swap](tests/swap.kpl) in `7` rồi `3` trên hai dòng. Trong [swap.s](Code_Version4/asm/swap.s), main đặt x và y tại `16(s0)` và `20(s0)`, rồi truyền **địa chỉ** qua a0 và a1. Swap dùng `lw` để đọc hai giá trị và `sw` để ghi vào hai ô gốc.

`sp` và `s0` phục vụ khung ngăn xếp lúc chạy. Việc dùng khung nhớ này độc lập với việc sinh mã máy ngăn xếp khi biên dịch. Ví dụ, main của Swap cần khung 32 byte, còn main của Tich có thể dùng toàn thanh ghi nên khung dài 0 byte.

Các ví dụ khác có thể chạy bằng cách thay tên tệp ở bước 2 và 3.

| Chương trình | Nhập | Kết quả | Nội dung |
|---|---|---|---|
| [increment](tests/increment.kpl) | 5 | 6 | Cập nhật x bằng `addi s1, s1, 1` |
| [demo_tang](tests/demo_tang.kpl) | 7 | 17 | Cộng hằng 10 |
| [demo_tongbp](tests/demo_tongbp.kpl) | 6 | 77 | Tổng bình phương 4, 5, 6 |
| [alias](tests/alias.kpl) | Không cần | 10 | Hai tham biến cùng trỏ tới một ô nhớ |

## 4. So sánh bốn phiên bản

Bảng chỉ đếm đoạn cập nhật `x := x + 1` trong [increment.kpl](tests/increment.kpl), bỏ phần nhập, in và dựng khung.

| Phiên bản | Cách sinh mã | Số lệnh | Số lệnh lw hoặc sw |
|---|---|---:|---:|
| [V1](Code_Version1/README.md) | Tạo `CodeBlock` rồi dịch từng lệnh máy ngăn xếp | 13 | 10 |
| [V2](Code_Version2/README.md) | Phát hợp ngữ trực tiếp, đặt giá trị tạm trong bộ nhớ | 10 | 8 |
| [V3](Code_Version3/README.md) | Dùng thanh ghi tạm và chọn lệnh tức thời | 3 | 2 |
| [V4](Code_Version4/README.md) | Phân tích thời gian sống trên TAC và giữ x trong s1 | 1 | 0 |

[V3](Code_Version3/asm/increment.s) đọc x, cộng 1 trong t0 rồi ghi lại ô nhớ. [V4](Code_Version4/asm/increment.s) giữ x trong s1 cả trước và sau phép gán.

~~~asm
# V3
lw   t0, 16(s0)
addi t0, t0, 1
sw   t0, 16(s0)

# V4
addi s1, s1, 1
~~~

Để tự trích các lệnh, chạy `python tools/build.py` rồi `python tools/compare.py`. Xem [kết quả so sánh](results/increment.txt). Cờ `-ir` ở V1 in mã máy ngăn xếp, còn ở V4 in TAC.

## 5. Kiểm thử và đo kích thước mã

Chạy từ `KPL_Direct`. Tùy chọn `--reference` xây dựng thêm trình dịch và máy ảo gốc để đối chiếu đầu ra.

~~~powershell
python tools/build.py --reference
python tools/check.py --jobs 4
python tools/check_slides.py
python tools/stress.py
~~~

| Phép đo | V1 | V2 | V3 | V4 |
|---|---:|---:|---:|---:|
| Tổng byte vùng `.text` của 31 tệp | 19 040 | 15 504 | 7 424 | 4 824 |
| Tổng số lệnh thực thi của 38 ca xác định | 22 456 | 19 149 | 8 522 | 6 374 |
| Số lệnh thực thi riêng Tich với n = 5 | 381 | 287 | 145 | 56 |

- [size.csv](results/size.csv) tính mỗi tệp một lần sau khi RARS khai triển lệnh giả. Tổng mã V4 giảm **74,66%** so với V1.
- [runs.csv](results/runs.csv) ghi 152 lượt khớp trên 38 ca × 4 bản. Bốn lượt [example4](tests/example4.kpl) được ghi riêng là `UNDEFINED` vì hàm SUM thiếu phép gán kết quả. Xem [fixed4](tests/fixed4.kpl) để đối chiếu.
- [slides.csv](results/slides.csv) ghi 20 lượt cho `demo_tang`, `tich` và `demo_swap`. Tich nằm ngoài tập 31 tệp. V4 có 24 lệnh cơ bản trong Tich, chiếm 96 byte. Với n = 5, vòng lặp và lời gọi hàm làm bộ đếm đạt 56 lệnh thực thi.
- [stress.py](tools/stress.py) sinh 120 biểu thức với hạt giống 3323 và đối chiếu với Python cùng máy ảo. Mỗi bản đạt 120/120.

Số byte đo kích thước mã, còn `ic` đếm lệnh trên đường chạy với đầu vào cụ thể. Hai chỉ số này chưa cho biết thời gian chạy trên phần cứng. V4 dùng dịch vụ nhập xuất của RARS, dùng t5 để truyền liên kết tĩnh khi cần và chưa kiểm tra biên mảng lúc chạy.

