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
    <title>Phiếu nhập kho</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <style>
        .table td, .table th {
            vertical-align: middle;
        }
    </style>
</head>
<body>

<div class="container mt-4">
    <h3 class="text-center mb-4">Phiếu nhập kho</h3>

    <form action="nhapKhoServlet" method="post">
        <div class="form-row mb-3">
            <div class="col-md-3">
                <label>Chọn loại nhập</label>
                <select class="form-control" name="receiptType">
                    <option value="nhập từ nhà cung cấp">Nhập mua</option>
                    <option value="trả từ khách hàng">Trả hàng</option>
                    <option value="điều chỉnh">Điều chỉnh</option>
                </select>
            </div>
            <div class="col-md-6">
                <label>Ghi chú</label>
                <input type="text" class="form-control" name="note">
            </div>
        </div>

        <div class="form-row mb-3">

            <div class="col-md-6">
                <label>Chọn mặt hàng</label>
                <select class="form-control" name="productId">
                    <option value="">-- Chọn mặt hàng --</option>

                    <c:forEach var="p" items="${requestScope.products}">
                        <option value="${p.productID}">${p.name}</option>
                    </c:forEach>
                </select>
            </div>
        </div>

        <button type="button" class="btn btn-success mb-3">+ Thêm mục đã chọn</button>



        <!-- Bảng chi tiết sản phẩm -->
        <table class="table table-bordered">
            <thead class="thead-light">
            <tr>
                <th>Name</th>
                <th>Số lượng</th>
                <th>Giá</th>
                <th>Tổng giá</th>
            </tr>
            </thead>
            <tbody>
            <tr>
                <td>Mì</td>
                <td> 5</td>
                <td>24.000 đ</td>
                <td>100.000 đ</td>

                <td><button class="btn btn-danger">Xóa</button></td>
            </tr>
            <tr>
                <td>Mì</td>
                <td> 5</td>
                <td>24.000 đ</td>
                <td>100.000 đ</td>

                <td><button class="btn btn-danger">Xóa</button></td>
            </tr>
            </tbody>
        </table>

        <div class="text-right">
            <button type="submit" class="btn btn-primary">Nhập kho</button>
        </div>
    </form>
</div>

</body>
</html>
