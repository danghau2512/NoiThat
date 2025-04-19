<%--
  Created by IntelliJ IDEA.
  User: ASUS
  Date: 04/10/25
  Time: 4:40 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/notyf@3/notyf.min.css">
<script src="https://cdn.jsdelivr.net/npm/notyf@3/notyf.min.js"></script>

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

    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/notyf@3/notyf.min.css">

    <script src="https://cdn.jsdelivr.net/npm/notyf@3/notyf.min.js"></script>
    <script src="https://code.jquery.com/jquery-3.6.4.min.js"></script>

</head>
<body>

<div class="container mt-4">
    <h3 class="text-center mb-4">Phiếu nhập kho</h3>

    <form action="nhapKhoServlet" method="post">
        <div class="form-row mb-3">
            <div class="col-md-3">
                <label>Chọn loại nhập</label>
                <select class="form-control" id="receiptType">
                    <option value="nhập từ nhà cung cấp">Nhập mua</option>
                    <option value="trả từ khách hàng">Trả hàng</option>
                    <option value="điều chỉnh">Điều chỉnh</option>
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
            <!-- Dòng mới sẽ được thêm ở đây -->
            </tbody>        </table>

        <div class="text-right">
            <button type="button" id="btnSubmit" class="btn btn-primary">Nhập kho</button>
        </div>
    </form>
</div>

<script>
    $(document).ready(function () {
        $('#btn-add-item').click(function () {
            const select = $('#productId');
            const selectOption = select.find("option:selected");
            const id = selectOption.val()
            const name = selectOption.text()
            const price =  selectOption.data("price")
            const quantity = parseInt($("#quantity").val());


            if (!id || isNaN(quantity) || isNaN(price) || quantity <= 0 || price <= 0) {
                const notyf = new Notyf();
                notyf.error(`Vui lòng nhập tên và số lượng phù hợp`);
                return
            }


            const total = quantity * price;

            var newRow = "<tr>" +
                "<td>" +
                "<input type='hidden' name='productIds' value='" + id + "'>" +
                name +
                "</td>" +
                "<td>" +
                "<input type='hidden' name='quantities' value='" + quantity + "'>" +
                quantity +
                "</td>" +
                "<td>" +
                "<input type='hidden' name='prices' value='" + price + "'>" +
                price.toLocaleString() + " đ" +
                "</td>" +
                "<td>" + total.toLocaleString() + " đ</td>" +
                "<td><button type='button' class='btn btn-danger btn-delete'>Xóa</button></td>" +
                "</tr>";

            $("#itemTableBody").append(newRow);

            $("#productId").val("");
            $("#quantity").val("1");
        });

        $("#itemTableBody").on("click", ".btn-delete", function () {
            $(this).closest("tr").remove();
        });
        });


    $("#btnSubmit").click(function () {
        const select = $('#receiptType');
        const selectOption = select.find("option:selected");
        const receiptType = selectOption.val()
        const note = $('#note').val()
        let items = [];
        $("#itemTableBody tr").each(function () {
            const productId = $(this).find("input[name='productIds']").val();
            const quantity = $(this).find("input[name='quantities']").val();
            const price = $(this).find("input[name='prices']").val();

            items.push({
                productId: productId,
                quantity: quantity,
                price: price
            });
        });
        if ( items.size == 0 || select.isEmpty()) {
            const notyf = new Notyf();
            notyf.error(`Vui lòng nhập đầy đủ thông tin`);
            return
        }

        const payload = {
            receiptType: receiptType,
            note: note,
            items: items
        };

        fetch("stock-receipt-admin", {
            method: "POST",
            headers: {
                "Content-Type": "application/json"
            },
            body: JSON.stringify(payload)
        })
            .then(res => res.json())
            .then(data => {
                const notyf =  Notyf()

                if (data.success) {
                    notyf.success(data.message);

                    $("#itemTableBody").empty();
                    $("#productId").val("");
                    $("#quantity").val("1");
                    $('#note').val('');
                } else {
                    notyf.error(data.message);
                }
            })

    });


</script>


</body>
</html>
