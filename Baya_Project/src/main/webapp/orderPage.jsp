<!DOCTYPE html>
<html>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<head>

    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ADMIN</title>

    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
    <%@ taglib prefix="f" uri="http://java.sun.com/jsp/jstl/fmt" %>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/twitter-bootstrap/5.3.0/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.datatables.net/2.2.1/css/dataTables.bootstrap5.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css"
          integrity="sha512-SnH5WK+bZxgPHs44uWIX+LLJAJ9/2PkPKZ5QiAj6Ta86w+fsb2TkcmfRyVX3pBnMFcV7oQPJkl9QevSCWr3W6A=="
          crossorigin="anonymous" referrerpolicy="no-referrer"/>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/notyf@3/notyf.min.css">
    <script src="https://cdn.jsdelivr.net/npm/notyf@3/notyf.min.js"></script>
    <link rel="stylesheet" href="assets/css/layout/styleAdmin.css">
</head>

<body>

<h1> ${requestScope.success}</h1>
<c:if test="${requestScope.success != null}">
    <script>



        notifyUpdate(${requestScope.success});
    </script>
</c:if>


<div class="wrapper">
    <!-- Sidebar -->
    <aside id="sidebar">
        <div class="d-flex">
            <button class="toggle-btn" type="button"><i class="fa-solid fa-border-all fa-lg"></i></button>
            <div class="sidebar-logo"><a href="adminPage.jsp">Admin</a></div>
        </div>
        <ul class="sidebar-nav">
            <li class="sidebar-item"><a href="adminPage.jsp" class="sidebar-link d-flex gap-3"><i class="fa-solid fa-house"></i> <div>Tổng Quan</div></a></li>
            <li class="sidebar-item"><a href="userPage.jsp" class="sidebar-link d-flex gap-3"><i class="fa-solid fa-person"></i> <div>Danh Sách Người Dùng</div></a></li>
            <li class="sidebar-item"><a href="productsPage.jsp" class="sidebar-link d-flex gap-3"><i class="fa-solid fa-chair"></i> <div>Danh Sách Sản Phẩm</div></a></li>
            <li class="sidebar-item"><a href="orderPage.jsp" class="sidebar-link d-flex gap-3"><i class="fa-solid fa-file-invoice-dollar"></i> <div>Danh Sách Đơn Hàng</div></a></li>
            <li class="sidebar-item"><a href="promotionPage.jsp" class="sidebar-link d-flex gap-3"><i class="fa-solid fa-gift"></i> <div>Danh Sách Khuyến Mãi</div></a></li>
            <li class="sidebar-item"><a href="newsPage.jsp" class="sidebar-link d-flex gap-3"><i class="fa-solid fa-newspaper"></i> <div>Danh Sách Tin Tức</div></a></li>
            <li class="sidebar-item"><a href="#" class="sidebar-link d-flex gap-3"><i class="fa-solid fa-right-from-bracket"></i> <div>Đăng Xuất</div></a></li>
        </ul>
    </aside>

    <!-- Nội dung chính -->
    <div class="container orders-container">
        <!-- Breadcrumb -->
        <nav aria-label="breadcrumb" class="orders-breadcrumb">
            <ul class="breadcrumb">
                <li class="breadcrumb-item"><a href="adminPage.html"><i class="fa-solid fa-house"></i> Tổng Quan</a></li>
                <li class="breadcrumb-item active" aria-current="page"><i class="fa-solid fa-file-invoice-dollar"></i> Danh Sách Đơn Hàng</li>
            </ul>
        </nav>

        <!-- Header -->
        <div class="row header-list">
            <div class="col-md-4">
                <div class="name-table">Danh Sách Đơn Hàng</div>
                <div class="d-flex quantity-container">
                    <div style="font-size: 1.2rem; font-weight: bold;">Số Lượng:</div>
                    <div  id="quantityitem" class="quantity-item badge bg-success" >100</div>
                    <div>Đơn Hàng</div>
                </div>
            </div>
        </div>

        <!-- Danh sách đơn hàng -->
        <div class="row table-container">
            <div class="col-12">
                <table class="table table-bordered table-striped" id="table-order">
                    <thead class="table-dark">
                    <tr>
                        <th>STT</th>
                        <th>Khách Hàng</th>
                        <th>Ngày Đặt</th>
                        <th>Địa Chỉ Giao</th>
                        <th>Thành Tiền</th>
                        <th>Trạng Thái ĐH</th>
                        <th>Số điện thoại</th>
                        <th>Tùy Chọn</th>
                    </tr>
                    </thead>
                </table>
            </div>
        </div>
    </div>
</div>

<!-- Modal Xác Nhận Xóa -->
<div class="modal fade" id="deleteModal" tabindex="-1" aria-labelledby="deleteModalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="deleteModalLabel">Xác Nhận Xóa</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">Bạn có chắc chắn muốn xóa đơn hàng này không?</div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Không</button>
                <button type="button" class="btn btn-danger" id="confirmDeleteBtn">Đồng Ý</button>
            </div>
        </div>
    </div>
</div>

<!-- Modal Xác Nhận Đơn Hàng -->
<div class="modal fade" id="confirmOrderModal" tabindex="-1" aria-labelledby="confirmOrderModalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title"  id="confirmOrderModalLabel">Xác Nhận Đơn Hàng</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">Bạn có chắc chắn muốn xác nhận đơn hàng này không?</div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Hủy</button>
                <button type="button" class="btn btn-success" id="confirmOrderBtn">Xác Nhận</button>
            </div>
        </div>
    </div>
</div>

<!-- Thư viện JS -->
<script src="https://code.jquery.com/jquery-3.7.1.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/twitter-bootstrap/5.3.0/js/bootstrap.bundle.min.js"></script>
<script src="https://cdn.datatables.net/2.2.1/js/dataTables.js"></script>
<script src="https://cdn.datatables.net/2.2.1/js/dataTables.bootstrap5.js"></script>

<script>

    let selectedOrderId = null;





    $(document).on('click', '.btn-confirm-status', function () {
        const id = $(this).data('id');
        const idstatus = $(this).data('id-status');

        console.log(idstatus);


        $('#confirmOrderModal').data('order-id', id);
        $('#confirmOrderModal').data('order-idstatus', idstatus);

        console.log($('#confirmOrderModal').data('order-idstatus'));



    });

    $('#confirmOrderBtn').on('click', function () {

        var id = $('#confirmOrderModal').data('order-id');
        var idstatus = $('#confirmOrderModal').data('order-idstatus');
        console.log(idstatus);

        fetch('/Baya_Project/order-handler-admin', {
            method: 'POST',
            headers: {'Content-Type': 'application/x-www-form-urlencoded'},
            body: 'id=' + id + '&idstatus=' + idstatus
        })
            .then(response => {
                return response.json();
            })
            .then(data => {
                if(data.success){

                        console.log("Cập nhật trạng thái thành công!");
                    $('#confirmOrderModal').modal('hide');
                    const button = $(`.btn-confirm-status[data-id="${id}"]`);
                        $('#table-order').DataTable().ajax.reload();
                }else{

                    function notifyUpdate(success){
                        const notyf = new Notyf();
                        if(success){
                            notyf.success(`Cập nhật đơn hàng thành công`);
                        }else{
                            notyf.error(`Cập nhật thất bại sản phẩm trong kho đã hết`);
                        }
                    }


                    $('#confirmOrderModal').modal('hide');

                    notifyUpdate(false);
                }


            })
            .catch(error => console.error('Error:', error));


    });


    let table = $('#table-order').DataTable({
        "ajax": "order-list-admin",
        "columns": [
            { "data": "orderId" },
            { "data": "fullname" },
            { "data": "createAt" },
            { "data": "address" },
            { "data": "totalPrice" },
            { "data": "orderStatusName" },
            { "data": "phoneNumber" },
            {
                "data": "actions",
                "orderable": false,
                "searchable": false
            }
        ],
        "initComplete": function () {
            let totalRowCount = table.rows().count();
            document.getElementById("quantityitem").textContent = totalRowCount;
        }
    });



    function getStatusIcon(status) {

            switch (parseInt(status)) {
                case 1:
                    return "<i class='fa-solid fa-spinner' style='color: white;'></i>";
                case 2:
                    return "<i class='fa-solid fa-truck' style='color: white;'></i>";
                case 3:
                    return "<i class='fa-solid fa-check' style='color: white;'></i>";
                case 4:
                    return "<i class='fa-solid fa-ban' style='color: white;'></i>";

            }
        }


</script>
</body>
</html>
