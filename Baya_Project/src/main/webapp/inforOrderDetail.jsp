<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%--
  Created by IntelliJ IDEA.
  User: ASUS
  Date: 01/02/25
  Time: 3:59 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chi Tiết Đơn Hàng</title>
    <link rel="stylesheet" href="./assets/css/pages/inforOrderDetail.css">

    <link rel="stylesheet" href="./assets/fonts/stylesheet.css">
    <link rel="stylesheet" href="./assets/css/styles.css">


</head>


<div class="order-details">
    <div class="order-header">
        <h2>ĐƠN HÀNG #52</h2>
        <span>Ngày 10 tháng 24 năm 2024</span>
    </div>
    <div class="customer-info">
        <h4>Thông tin khách hàng</h4>
        <p>Họ tên: Nguyen Van A</p>
        <p>Email: nguyenvana@gmail.com</p>
        <p>Số điện thoại: 21312313</p>
        <p>Địa chỉ giao hàng: Đại học Nông Lâm TPHCM</p>
        <p>Ghi chú: Đơn hàng quá ngonn tuyệt vời shopp ơi</p>
    </div>
    <div class="order-status">

        <div class="status-bar">
            <div class="status-step status-active">
                <div class="status-circle"></div>
                <span>Đang xử lý</span>
            </div>
            <div class="status-step">
                <div class="status-circle"></div>
                <span>Đang vận chuyển</span>
            </div>
            <div class="status-step">
                <div class="status-circle"></div>
                <span>Đã giao</span>
            </div>
        </div>
    </div>

    <div class="product-item">

        <img src="./assets/images/product/bawl.jpg" alt="Product Image">
        <span class="des-name">Bát ăn cơm gốm sứ ANNE màu ngẫu nhiên H5.7xD11.3</span>

        <span class="price">351,000₫</span>
        <p class="quality">2</p>

    </div>

    <div class="order-summary">

        <div class="summary-item">
            <h4>Tổng hợp</h4>
            <p>Tổng phụ thu: <span> 80.000 đ</span></p>
            <p>Phí vận chuyển: <span> 10 đ</span></p>
            <p>Tổng: <span> 10 đ</span></p>
            <p>Thanh toán bằng tiền mặt khi giao hàng</p>


        </div>
    </div>
    <div class="order-footer">
        <button class="btn-cancel" onclick="">Quay lai</button>
    </div>
</div>
<body>


</body>
</html>
