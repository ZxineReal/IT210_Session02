<%--
  Created by IntelliJ IDEA.
  User: LOQ 2023
  Date: 4/8/2026
  Time: 8:56 AM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<html>
<head>
    <title>Kết quả tìm kiếm</title>

    <style>
        .sold-out { color: red; font-weight: bold; }
        .low { color: orange; font-weight: bold; }
        .ok { color: green; }
        .free { background: green; color: white; padding: 3px 6px; }
        .disabled { color: gray; pointer-events: none; }
    </style>

</head>

<body>

<h2>
    Kết quả tìm kiếm cho:
    <c:out value="${keyword}" />
</h2>

<p>
    Tìm thấy ${fn:length(events)} sự kiện
</p>

<c:if test="${empty events}">
    <p>Không tìm thấy sự kiện nào phù hợp.</p>
</c:if>

<c:if test="${not empty events}">

    <table border="1" width="100%">
        <tr>
            <th>STT</th>
            <th>Tên sự kiện</th>
            <th>Ngày tổ chức</th>
            <th>Giá vé</th>
            <th>Vé còn lại</th>
            <th>Thao tác</th>
        </tr>

        <c:forEach var="event" items="${events}" varStatus="loop">

            <tr>

                <td>${loop.count}</td>

                <td>
                    <c:out value="${event.name}" />
                </td>

                <td>${event.date}</td>

                <td>
                    <c:choose>

                        <c:when test="${event.price == 0}">
                            <span class="free">MIỄN PHÍ</span>
                        </c:when>

                        <c:otherwise>
                            <fmt:formatNumber value="${event.price}" type="number"/>
                        </c:otherwise>

                    </c:choose>
                </td>

                <td>

                    <c:choose>

                        <c:when test="${event.remainingTickets == 0}">
                            <span class="sold-out">HẾT VÉ</span>
                        </c:when>

                        <c:when test="${event.remainingTickets < 10}">
<span class="low">
Sắp hết (còn ${event.remainingTickets} vé)
</span>
                        </c:when>

                        <c:otherwise>
<span class="ok">
        ${event.remainingTickets}
</span>
                        </c:otherwise>

                    </c:choose>

                </td>

                <td>

                    <c:url var="bookUrl" value="/events/${event.id}/book"/>

                    <c:choose>

                        <c:when test="${event.remainingTickets == 0}">
                            <span class="disabled">Đặt vé</span>
                        </c:when>

                        <c:otherwise>
                            <a href="${bookUrl}">Đặt vé</a>
                        </c:otherwise>

                    </c:choose>

                </td>

            </tr>

        </c:forEach>

    </table>

</c:if>

<br>

<c:if test="${not empty events}">
    <p>
        Sự kiện đầu tiên:
            ${fn:toUpperCase(events[0].name)}
    </p>
</c:if>

<p>
    Số ký tự keyword:
    ${fn:length(keyword)} ký tự
</p>

</body>
</html>
