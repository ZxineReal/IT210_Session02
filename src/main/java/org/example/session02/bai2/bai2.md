| # | Vị trí | Loại vấn đề | Mô tả chi tiết hậu quả |
|---|--------|-------------|-------------------------|
| 1 | `<%! private int requestCounter = 0; %>` | Race Condition | Biến dùng chung giữa nhiều request gây sai dữ liệu khi nhiều người truy cập |
| 2 | `<% for(...) { %>` | Logic trong View | Vi phạm nguyên tắc Thin View, khó bảo trì |
| 3 | `<%= student.getName(); %>` | XSS | Không escape dữ liệu, có thể bị chèn script |
| 4 | `<!-- <% ... %> -->` | Comment sai | Code Java vẫn chạy dù bị comment HTML |
| 5 | `<%= total; %>;` | Dấu chấm phẩy dư | Có thể gây lỗi hiển thị hoặc lỗi biên dịch |