<%--
  Created by IntelliJ IDEA.
  User: ASUS
  Date: 04/10/25
  Time: 4:40 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>


<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Phiếu xuất kho</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <style>
        .table td, .table th {
            vertical-align: middle;
        }
    </style>

    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/notyf@3/notyf.min.css">

    <script src="https://cdn.jsdelivr.net/npm/notyf@3/notyf.min.js"></script>
    <script src="https://code.jquery.com/jquery-3.6.4.min.js"></script>

</head>
<body>

<div class="container mt-4">
    <h3 class="text-center mb-4">Phiếu xuất kho</h3>

    <form action="nhapKhoServlet" method="post">
        <div class="form-row mb-3">
            <div class="col-md-3">
                <label>Chọn loại xuất</label>
                <select class="form-control" id="receiptType">
                    <option value="bán cho khách hàng">Bán cho khách hàng</option>
                    <option value="trả nhà cung cấp">Trả nhà cung cấp</option>
                    <option value="hết hạn">Hết hạn</option>
                    <option value="điều chỉnh">Hết hạn</option>

                </select>
            </div>
            <div class="col-md-6">
                <label>Ghi chú</label>
                <input type="text" class="form-control" id="note">
            </div>
        </div>

        <div class="form-row mb-3">

            <div class="col-md-6">
                <label>Chọn mặt hàng</label>
                <select class="form-control" id="productId">
                    <option value="">-- Chọn mặt hàng --</option>

                    <c:forEach var="p" items="${requestScope.products}">
                        <option value="${p.productID}"   data-price="${p.price}">${p.name}</option>
                    </c:forEach>
                </select>

                <input type="number" id="quantity" name="quantity" class="form-control mt-3 col-md-3" value="1" min="1">


            </div>


        </div>

        <button type="button" class="btn btn-success mb-3" id="btn-add-item">+ Thêm mục đã chọn</button>



        <table class="table table-bordered"  id="itemTable">
            <thead class="thead-light">
            <tr>
                <th>Name</th>
                <th>Số lượng</th>
                <th>Giá</th>
                <th>Tổng giá</th>
            </tr>
            </thead>
            <tbody id="itemTableBody">
            </tbody>        </table>

        <div class="text-right">
            <button type="button" id="btnSubmit" class="btn btn-primary">Xuất kho</button>
        </div>
    </form>
</div>

<script>


</script>


</body>
</html>
