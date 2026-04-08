<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html>
<head>
  <title>Báo cáo điểm sinh viên</title>
  <style>
    table {
      border-collapse: collapse;
      width: 100%;
    }
    th, td {
      border: 1px solid #ccc;
      padding: 8px;
      text-align: center;
    }
    th {
      background-color: #f2f2f2;
    }
    .pass {
      color: green;
      font-weight: bold;
    }
    .fail {
      color: red;
      font-weight: bold;
    }
  </style>
</head>
<body>

<h2>Báo cáo điểm sinh viên</h2>

<table>
  <thead>
  <tr>
    <th>STT</th>
    <th>Tên sinh viên</th>
    <th>Mã sinh viên</th>
    <th>Điểm</th>
    <th>Kết quả</th>
  </tr>
  </thead>
  <tbody>

  <c:forEach var="student" items="${students}" varStatus="loop">
    <tr>
      <td>${loop.index + 1}</td>
      <td>
        <c:out value="${student.name}" />
      </td>
      <td>
        <c:out value="${student.id}" />
      </td>
      <td>
        <c:out value="${student.score}" />
      </td>

      <td>
        <c:choose>
          <c:when test="${student.score >= 5}">
            <span class="pass">Đạt</span>
          </c:when>
          <c:otherwise>
            <span class="fail">Trượt</span>
          </c:otherwise>
        </c:choose>
      </td>

    </tr>
  </c:forEach>

  <c:if test="${empty students}">
    <tr>
      <td colspan="5">Không có dữ liệu</td>
    </tr>
  </c:if>

  </tbody>
</table>

</body>
</html>