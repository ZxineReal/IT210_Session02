<%--
  Created by IntelliJ IDEA.
  User: LOQ 2023
  Date: 4/8/2026
  Time: 8:54 AM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<html>
<head>
    <title>Login</title>
</head>
<body>

<h2>Đăng nhập</h2>

<form method="post" action="login">
    Username: <input type="text" name="username"/><br><br>
    Password: <input type="password" name="password"/><br><br>

    <button type="submit">Login</button>
</form>

<c:if test="${not empty error}">
    <p style="color:red">${error}</p>
</c:if>

</body>
</html>