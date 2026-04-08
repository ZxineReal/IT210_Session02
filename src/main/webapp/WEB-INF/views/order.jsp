<%--
  Created by IntelliJ IDEA.
  User: LOQ 2023
  Date: 4/8/2026
  Time: 8:54 AM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<html>
<head>
    <title>Danh sách đơn hàng</title>
</head>
<body>

<h2>
    Xin chào, ${sessionScope.loggedUser} !
    Vai trò: ${sessionScope.role}
</h2>

<a href="logout">Đăng xuất</a>

<table border="1" width="100%">
    <tr>
        <th>Mã đơn</th>
        <th>Sản phẩm</th>
        <th>Tổng tiền</th>
        <th>Ngày đặt</th>
    </tr>

    <c:forEach var="order" items="${orders}">
        <tr>
            <td>${order.id}</td>
            <td>${order.product}</td>
            <td>
                <fmt:formatNumber value="${order.total}" type="currency" currencySymbol="₫"/>
            </td>
            <td>
                <fmt:formatDate value="${order.date}" pattern="dd/MM/yyyy"/>
            </td>
        </tr>
    </c:forEach>

</table>

<br>

<h3>
    Tổng lượt xem đơn hàng toàn hệ thống:
    ${applicationScope.totalViewCount}
</h3>

</body>
</html>