<%--
  Created by IntelliJ IDEA.
  User: ASUS
  Date: 05/08/25
  Time: 11:25 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="f" uri="http://java.sun.com/jsp/jstl/fmt" %>

<html>
<head>
    <link href="./assets/css/pages/return_request.css">
    <title>Yêu cầu hoàn trả đơn hàng</title>

</head>
<body>
<div class="container">
    <h2>Yêu cầu hoàn trả cho đơn hàng</h2>

    <form action="return-request" method="post" enctype="multipart/form-data">
        <input type="hidden" name="orderID" value="${requestScope.order.orderId}"/>

        <label for="reason">Lý do hoàn trả:</label>
        <textarea name="reason" id="reason" rows="7" required placeholder="Nhập lý do bạn muốn trả hàng...">${requestScope.returnRequest.reason}</textarea>

        <label for="image">Hình ảnh sản phẩm (bắt buộc):</label>
        <input type="file" name="image" accept="image/*" required />

        <c:if test="${not empty requestScope.returnRequest.imagePath}">
            <img src="${requestScope.returnRequest.imagePath}" class="image-preview" alt="Ảnh đã gửi"/>
        </c:if>

        <button type="submit" class="submit-btn">Gửi yêu cầu hoàn trả</button>
    </form>

    <c:if test="${not empty requestScope.returnRequest.adminNote}">
        <div class="admin-feedback">
            <h4>Phản hồi từ quản trị viên</h4>
            <p><strong>Trạng thái:</strong> ${requestScope.returnRequest.status}</p>
            <p><strong>Ghi chú:</strong> ${requestScope.returnRequest.adminNote}</p>
            <p><strong>Ngày phản hồi:</strong> <f:formatDate value="${requestScope.returnRequest.responseDate}" pattern="dd/MM/yyyy HH:mm"/></p>
        </div>
    </c:if>
</div>
</body>
</html>

