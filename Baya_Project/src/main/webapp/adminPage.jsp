<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%--
  Created by IntelliJ IDEA.
  User: PHAMTAI
  Date: 12/11/2024
  Time: 11:02 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>

<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ADMIN</title>
    <link href="https://cdn.lineicons.com/4.0/lineicons.css" rel="stylesheet"/>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet"
          integrity="sha384-T3c6CoIi6uLrA9TneNEoa7RxnatzjcDSCmG1MXxSR1GAsXEV/Dwwykc2MPK8M2HN" crossorigin="anonymous">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/js/fontawesome.min.js">
    <script src="https://kit.fontawesome.com/68512d5542.js" crossorigin="anonymous"></script>

    <link rel="stylesheet" href="assets/css/layout/styleAdmin.css">
</head>

<body>
<div class="wrapper">
    <aside id="sidebar">
        <div class="d-flex">
            <button class="toggle-btn" type="button">
                <i class="fa-solid fa-border-all fa-lg"></i>
            </button>
            <div class="sidebar-logo">
                <a href="adminPage.jsp">Admin </a>
            </div>
        </div>
        <ul class="sidebar-nav">
            <li class="sidebar-item ">
                <a href="adminPage.jsp" class="sidebar-link d-flex gap-3">
                    <i class="fa-solid fa-house"></i>
                    <div>Tổng Quan</div>
                </a>
            </li>
            <li class="sidebar-item ">
                <a href="userPage.jsp" class="sidebar-link d-flex gap-3">
                    <i class="fa-solid fa-person"></i>
                    <div>Danh Sách Người Dùng</div>
                </a>
            </li>
            <li class="sidebar-item">
                <a href="productsPage.jsp" class="sidebar-link d-flex gap-3 ">
                    <i class="fa-solid fa-chair"></i>
                    <div>Danh Sách Sản Phẩm</div>
                </a>
            </li>
            <li class="sidebar-item">
                <a href="orderPage.jsp" class="sidebar-link d-flex gap-3">
                    <i class="fa-solid fa-file-invoice-dollar"></i>
                    <div>Danh Sách Đơn Hàng</div>
                </a>
            </li>
            <li class="sidebar-item">
                <a href="promotionPage.jsp" class="sidebar-link d-flex gap-3">
                    <i class="fa-solid fa-gift"></i>
                    <div>Danh Sách Khuyến Mãi</div>
                </a>
            </li>
            <li class="sidebar-item">
                <a href="newsPage.jsp" class="sidebar-link d-flex gap-3" id="btn-logout">
                    <i class="fa-solid fa-newspaper"></i>
                    <div>Danh Sách Tin Tức</div>
                </a>
            </li>
            <li class="sidebar-item">
                <a href="#####" class="sidebar-link d-flex gap-3" id="btn-logout">
                    <i class="fa-solid fa-right-from-bracket"></i>
                    <div>Đăng Xuất</div>
                </a>
            </li>
        </ul>
    </aside>
    <!-- Phần Tổng Quan -->
    <div class="container mt-4 main-content">
        <div class="row mt-3 container-statisticalcard">
            <div class="col-md-3">
                <div class="card text-white mb-4  " style="background-color: #003366">
                    <div class="card-header d-flex">
                        <i class="fa-solid fa-chart-pie fa-2x "></i>
                        <h5 class="">Tổng Người Dùng</h5>
                    </div>
                    <div class="card-body">
                        <h3>${requestScope.totalUser}</h3>
                        <p>Người Dùng</p>
                    </div>
                </div>
            </div>

            <div class="col-md-3">
                <div class="card text-white mb-4" style="background-color: #003366">
                    <div class="card-header d-flex pr-1">
                        <i class="fa-brands fa-product-hunt fa-2x"></i>
                        <h5 class="">Tổng Sản Phẩm</h5>
                    </div>
                    <div class="card-body">
                        <h3>${requestScope.totalProduct} </h3>
                        <p>Sản Phẩm Trong Kho</p>
                    </div>
                </div>
            </div>

            <!-- Card Số doanh thu trong ngày -->
            <div class="col-md-3">
                <div class="card text-white mb-4" style="background-color: #003366">
                    <div class="card-header d-flex">
                        <i class="fa-solid fa-chart-line fa-2x mr-1"></i>
                        <h5>Doanh Thu Hôm Nay</h5>
                    </div>
                    <div class="card-body">
                        <h3>${requestScope.overturnMonth} Đ</h3>
                        <p>Danh Thu Trong Ngày Hôm Nay</p>
                    </div>
                </div>
            </div>

            <!-- Card Số Đơn Hàng -->
            <div class="col-md-3">
                <div class="card text-white mb-4" style="background-color: #003366">
                    <div class="card-header d-flex">
                        <i class="fa-solid fa-chart-line fa-2x mr-1"></i>
                        <h5>Doanh Thu Thang nay</h5>
                    </div>
                    <div class="card-body">
                        <h3>${requestScope.overturnToday} Đ </h3>
                    </div>
                </div>
            </div>
        </div>

        <!-- bảng đơn hàng gần đây -->
        <div class="row row-table-orderrecent">
            <h2 class="mb-4 listorder " style="color: black;"> Đơn Hàng Gần nhất</h2>

            <table class="table table-bordered table-striped">
                <thead class="table-dark">
                <tr>
                    <th>Mã Đơn Hàng</th>
                    <th>Khách Hàng</th>
                    <th>Ngày Đặt</th>
                    <th>Ngày Giao</th>
                    <th>Địa Chỉ Giao</th>
                    <th>Trạng Thái ĐH</th>
                </tr>
                </thead>
                <tbody>

               <c:forEach var="o" items="${requestScope.orderList}">
                   <tr>
                       <td>${o.orderId}</td>
                       <td>${o.fullname}</td>
                       <td>${o.getFormattedDateSimple()}</td>

                       <td>${o.getFormattedDateSimple2()}</td>
                       <td>${o.address}</td>


                       <td><span class="badge bg-secondary">${o.orderStatusName}</span></td>

                   </tr>
               </c:forEach>
                </tbody>
            </table>
        </div>
        <div class="row row-table-bestselling ">
            <h2 class="listorder " style="color: black;">Sản Phẩm Bán Chạy Trong Tháng</h2>

            <table class="table table-bordered table-striped">
                <thead class="table-dark">
                <tr>
                    <th>Mã SP</th>
                    <th>Ảnh</th>
                    <th>Tên sản phẩm</th>

                    <th>Giá</th>

                    <th>Ngày Tạo</th>
                    <th>Đã bán</th>
                    <th>Còn lại</th>

                </tr>
                </thead>
                <tbody>
               <c:forEach var="p" items="${requestScope.productList}">
                   <tr>
                       <td>${p.productID}</td>
                       <td><img src="${p.thumbnail}" alt="Image"
                                style="width: 50px; height: 50px;"></td>
                       <td>${p.name}</td>

                       <td>${p.price}</td>
                       <td>${p.createAt}</td>

                       <td>${p.quanlitySell}</td>
                       <td>${p.quanlityStock}</td>

                   </tr>
               </c:forEach>

                </tbody>
            </table>
        </div>
    </div>
</div>

</div>
<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.6/dist/umd/popper.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script src="assets/js/scriptAdmin.js"></script>

</body>

</html>