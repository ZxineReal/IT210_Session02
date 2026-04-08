# Giỏi 3 — Scope & Implicit Objects (Analysis)

## 1. Tại sao thông báo lỗi đăng nhập phải lưu vào Request Scope?

Thông báo lỗi đăng nhập chỉ cần hiển thị một lần sau khi người dùng submit form, vì vậy nên lưu vào Request Scope để dữ liệu chỉ tồn tại trong một request và tự động biến mất khi trang được tải lại. Nếu lưu vào Session Scope, thông báo lỗi sẽ tồn tại xuyên suốt phiên làm việc, dẫn đến việc người dùng đăng nhập thành công nhưng vẫn thấy thông báo lỗi cũ, gây nhầm lẫn và sai logic hệ thống.

---

## 2. Tại sao totalViewCount phải lưu vào Application Scope?

Biến totalViewCount dùng để đếm tổng số lượt xem đơn hàng của toàn hệ thống, vì vậy cần chia sẻ dữ liệu giữa tất cả người dùng. Application Scope phù hợp vì tồn tại suốt vòng đời ứng dụng và được dùng chung cho mọi session. Nếu lưu vào Session Scope, mỗi nhân viên sẽ có bộ đếm riêng, ví dụ nhân viên A xem 1 lần hiển thị 1, nhân viên B xem 1 lần cũng hiển thị 1, dẫn đến số liệu không phản ánh đúng tổng lượt xem toàn hệ thống.

---

## 3. Race Condition là gì và cách phòng tránh?

Race Condition là tình huống nhiều thread truy cập và thay đổi cùng một dữ liệu đồng thời khiến kết quả sai lệch. Đoạn code sau có thể gây Race Condition vì nhiều request có thể đọc cùng một giá trị count rồi tăng lên cùng lúc, dẫn đến mất dữ liệu:

```java
Integer count = (Integer) application.getAttribute("totalViewCount");
if (count == null) count = 0;
count++;
application.setAttribute("totalViewCount", count);