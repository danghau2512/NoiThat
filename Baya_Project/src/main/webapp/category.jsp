<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ADMIN</title>
    <link href="https://cdn.lineicons.com/4.0/lineicons.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet"
          integrity="sha384-T3c6CoIi6uLrA9TneNEoa7RxnatzjcDSCmG1MXxSR1GAsXEV/Dwwykc2MPK8M2HN" crossorigin="anonymous">

    <script src="https://kit.fontawesome.com/68512d5542.js" crossorigin="anonymous"></script>

    <link rel="stylesheet" href="//cdn.datatables.net/2.1.8/css/dataTables.dataTables.min.css">
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.1.0/jquery.min.js"></script>
    <script type="text/javascript" src="https://cdn.datatables.net/1.10.16/js/jquery.dataTables.min.js"></script>


    <!-- css data table -->
    <link rel="stylesheet" href="https://cdn.datatables.net/1.13.6/css/dataTables.bootstrap5.min.css">
    <script src="https://cdn.datatables.net/1.13.6/js/dataTables.bootstrap5.min.js"></script>


    <link rel="stylesheet" href="assets/css/layout/styleAdmin.css">
    <style>

        <jsp:include page="SharedViews/block_error.jsp" />

    </style>
</head>

<body>
<div class="wrapper">
    <jsp:include page="SharedViews/SideBarAdmin.jsp" />
    <!-- phần main -->
    <div class="container orders-container">
        <div class="row">
            <nav aria-label="breadcrumb" class="orders-breadcrumb">
                <ul class="breadcrumb">
                    <li class="breadcrumb-item"><a href="adminPage.html"><i class="fa-solid fa-house "
                                                                            style="margin:2px ;"></i>Tổng Quan</a></li>

                    <li class="breadcrumb-item active" aria-current="page"> <i class="fa-solid fa-newspaper"
                                                                               style="margin:2px ;"></i> Danh Sách Tin Tức</li>
                </ul>
            </nav>
        </div>
        <!-- phần header -->
        <%--            <div class="row header-list">--%>
        <%--                <div class="col-md-4 left-header">--%>
        <%--                    <div class="col-12">--%>
        <%--                        <div class="name-table">Danh Sách Tin Tức</div>--%>
        <%--                        <div class="d-flex quantity-container">--%>
        <%--                            <div class="" style="font-size: 1.2rem; font-weight: bold;">Số Lượng:</div>--%>
        <%--                            <div class="quantity-item badge bg-success">100</div>--%>
        <%--                            <div>Tin Tức</div>--%>
        <%--                        </div>--%>
        <%--                    </div>--%>
        <%--                </div>--%>
        <%--                <div class="col-md-8 right-header">--%>
        <%--                    <div class="d-flex">--%>
        <%--                        <div class="dropdown sort-container justify-content-between align-items-center">--%>
        <%--                            <div class="d-flex">--%>
        <%--                                <div class="pt-1">Sắp Xếp Theo:</div>--%>
        <%--                                <button class="btn btn-sortlist" type="button" style="" id="dropdownMenuButton"--%>
        <%--                                    data-bs-toggle="dropdown" aria-expanded="false">--%>
        <%--                                    <i class="fa-solid fa-sort"></i>--%>
        <%--                                </button>--%>
        <%--                                <ul class="dropdown-menu" aria-labelledby="dropdownMenuButton">--%>
        <%--                                    <li><a class="dropdown-item" href="#" data-sort="asc">Mặc định</a></li>--%>
        <%--                                    <li><a class="dropdown-item" href="#" data-sort="desc">Ngày đặt</a></li>--%>
        <%--                                    <li><a class="dropdown-item" href="#" data-sort="asc">Tên</a></li>--%>
        <%--                                </ul>--%>
        <%--                            </div>--%>

        <%--                        </div>--%>

        <%--                        <form class="d-flex search-container">--%>
        <%--                            <input class="form-control custom-search me-2" type="search" placeholder="Tìm kiếm..."--%>
        <%--                                aria-label="Search">--%>
        <%--                            <button class="btn btn-search" type="submit"><i--%>
        <%--                                    class="fa-solid fa-magnifying-glass"></i></button>--%>
        <%--                        </form>--%>
        <%--                    </div>--%>

        <%--                </div>--%>
        <%--            </div>--%>
        <!-- Hai nút thêm và xem sản phẩm đã xóa -->
        <div class="row button-center-container">
            <div class="col-md-6 button-left">
                <button class="btn btn-light btn-primary" id="btn-add" style="color: #fff">Thêm Danh mục</button>
            </div>

            <!-- <div class="col-md-6 button-right d-flex justify-content-end align-items-end">
            <button class="btn btn-light btn-primary align-items-end" id="btn-view-deleted">
                <a href="#####" style="color: #fff;">
                Số Sản Phẩm Đã Xóa:
                <div class="products-deleted badge bg-danger">10</div>
                </a>
            </button>
           </div> -->
        </div>
        <div class="modal fade" id="addCategoryModal" tabindex="-1" aria-labelledby="addCategoryModalLabel" aria-hidden="true">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title" id="addCategoryModalLabel">Thêm Danh Mục</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <form id="categoryForm">
                            <div class="mb-3">
                                <label for="categoryID" class="form-label">Mã Danh Mục</label>
                                <input type="text" class="form-control" id="categoryID" required>
                            </div>
                            <div class="mb-3">
                                <label for="categoryName" class="form-label">Tên Danh Mục</label>
                                <input type="text" class="form-control" id="categoryName" required>
                            </div>
                            <button type="submit" class="btn btn-primary">Thêm</button>
                        </form>
                    </div>
                </div>
            </div>
        </div>
        <style>
            .modal {
                align-items: center;
                justify-content: center;
            }
            .modal-dialog {
                max-width: 500px;
            }

            .modal-content {
                border-radius: 12px;
                padding: 20px;
            }

            .modal-header {
                text-align: center;
                border-bottom: none;
            }

            .modal-title {
                font-size: 20px;
                text-align: center;
                font-weight: bold;
                color: rgba(0, 0, 0, 0.88);
                width: 100%;
            }

            .mb-3 {
                margin-bottom: 15px;
            }

            .form-label {
                font-weight: 600;
                color: #616161;
                display: block;
            }

            .form-control {
                border-radius: 8px;
                padding: 10px;
                font-size: 14px;
                border: 1px solid #ccc;
            }
            .form-control:focus {
                border-color: #007bff;
                box-shadow: 0 0 5px rgba(0, 123, 255, 0.3);
            }
            .btn-primary {
                background-color: #007bff;
                border-radius: 8px;
                padding: 10px;
                font-size: 16px;
                text-align: center;
                width: 100%;
            }
            .btn-close {
                position: absolute;
                right: 35px;
                top: 30px;
            }
        </style>
        <!-- phần danh sách sản phẩm -->
        <div class="row table-container">
            <div class="col-12">

                <c:choose>
                    <c:when test="${message!=null}">

                        <div class="block_error " style="display: block; background-color: #1dc071 !important;">
                            <p  style="color: #fff8f8 !important;">${message}</p>

                        </div>


                    </c:when>

                    <c:otherwise>

                    </c:otherwise>
                </c:choose>

            </div>
            <table class="table table-bordered table-striped" id="list">
                <thead class="table-dark">
                <tr>
                    <th>STT</th>
                    <th>Mã </th>
                    <th>Tên Danh mục</th>

                    <th>Tùy Chọn</th>
                </tr>
                </thead>
                <tbody>
                <!-- Dữ liệu giả -->
                <c:set  var="count" value="0"></c:set>
                <c:forEach items="${list}" var="items">
                    <c:set  var="count" value="${count+1}"></c:set>

                    <tr>
                        <td>${count}</td>
                        <td>${items.categoryID}</td>
                        <td>${items.name}</td>


                        <td>

                            <a href="/editCategory?id=${items.categoryID}"><button class="btn btn-warning btn-sm"><i
                                    class="fa-solid fa-pen-to-square"></i></button></a>
                            <a href="/removeCategory?id=${items.categoryID}"> <button class="btn btn-danger btn-sm btn-delete"><i
                                    class="fa-solid fa-trash"></i></button> </a>
                        </td>
                    </tr>
                </c:forEach>

                </tbody>
            </table>
        </div>
    </div>
    <div class="row pagination-container">
        <div class="col-md-6 pagination-left">

        </div>
        <%--                <div class="col-md-6 pagination-right d-flex justify-content-end">--%>
        <%--                    <table>--%>
        <%--                        <tr>--%>
        <%--                            <td colspan="10">--%>
        <%--                                <nav aria-label="Page navigation">--%>
        <%--                                    <ul class="pagination justify-content-end pagination-menu">--%>
        <%--                                        <li class="page-item"><a class="page-link" href="#">Trước</a></li>--%>
        <%--                                        <li class="page-item"><a class="page-link" href="#">1</a></li>--%>
        <%--                                        <li class="page-item"><a class="page-link" href="#">2</a></li>--%>
        <%--                                        <li class="page-item"><a class="page-link" href="#">3</a></li>--%>
        <%--                                        <li class="page-item"><a class="page-link" href="#">Sau</a></li>--%>
        <%--                                    </ul>--%>
        <%--                                </nav>--%>
        <%--                            </td>--%>
        <%--                        </tr>--%>
        <%--                    </table>--%>
        <%--                </div>--%>
    </div>
</div>
<script>
    $(document).ready(function () {
        $("#btn-add").click(function () {
            $("#addCategoryModal").modal("show");
        });

        $("#categoryForm").submit(function (event) {
            event.preventDefault();

            var categoryID = $("#categoryID").val();
            var categoryName = $("#categoryName").val();

            $.ajax({
                type: "POST",
                url: "addCategory",
                data: { categoryID: categoryID, categoryName: categoryName },
                success: function (response) {
                    if (response === "success") {
                        alert("Thêm danh mục thành công!");
                        $("#addCategoryModal").modal("hide");
                        $.ajax({
                            type: "GET",
                            url: "categoryAdmin",
                            success: function (data) {
                                var tbody = $(data).find("#list tbody").html();
                                $("#list tbody").html(tbody);
                            }
                        });
                    } else {
                        alert("Thêm danh mục thất bại!");
                    }
                },
                error: function () {
                    alert("Lỗi! Không thể thêm danh mục.");
                }
            });
        });
    });
</script>
<!-- Phần modal popup thông báo xác nhận xóa -->
<!-- Modal xác nhận xóa -->
<!-- Thêm Popper.js và Bootstrap JS Bundle cho các tính năng JavaScript của Bootstrap -->
<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.6/dist/umd/popper.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script src="assets/js/scriptAdmin.js"></script>
<script>

</script>
<script>
    $(document).ready(function () {
        $('#list').DataTable();
    });
</script>
</body>


</html>