# Security Report — XSS & JSTL

## 1. XSS là gì?

XSS (Cross Site Scripting) là lỗ hổng bảo mật cho phép kẻ tấn công chèn mã JavaScript độc hại vào trang web, sau đó mã này sẽ được thực thi trên trình duyệt của người dùng.

Ví dụ input độc hại:

<script>alert(1)</script>

Nếu hiển thị trực tiếp:

${keyword}

Trình duyệt sẽ thực thi JavaScript và hiện popup.

Nếu dùng:

<c:out value="${keyword}" />

HTML output sẽ thành:

&lt;script&gt;alert(1)&lt;/script&gt;

Trình duyệt chỉ hiển thị text, không thực thi script → an toàn.

---

## 2. <c:if> vs <c:choose>

<c:if>

- Dùng cho điều kiện đơn giản
- Không có else

<c:choose>

- Tương đương if-else-if-else
- Dùng khi có nhiều điều kiện

Trong bài này:

Giá vé → dùng <c:choose> vì có 2 trường hợp (miễn phí / có giá)

Vé còn lại → dùng <c:choose> vì có 3 trường hợp

- Hết vé
- Sắp hết
- Bình thường

---

## 3. <c:url> giải quyết vấn đề gì?

Hardcode:

href="/events/1/book"

Nếu deploy tại:

http://localhost:8080/ticketing

Link sẽ lỗi:

http://localhost:8080/events/1/book

Sai path.

Dùng:

<c:url value="/events/${event.id}/book"/>

JSTL tự thêm context path:

http://localhost:8080/ticketing/events/1/book

Link luôn đúng khi deploy ở bất kỳ context path nào.