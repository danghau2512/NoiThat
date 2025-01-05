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
        .block_error {
            display: flex;

            align-items: center;
            border-radius: 5px;
            justify-content: center;
            height: 40px;
            width: 100%;
            background-color: #ffced2;
        }

        .block_error p {
            color: #dd2f2c;


        }
    </style>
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
                        <div>Danh Sách Sản Phẩm </div>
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
                    <a href="newsPage.jsp" class="sidebar-link d-flex gap-3" id=" btn-logout">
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
                    <button class="btn btn-light btn-primary" id="btn-add"><a href="/newsArticle"
                            style="color: #fff;">Thêm Tin Tức</a></button>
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

            <!-- phần danh sách sản phẩm -->
            <div class="row table-container">
                <div class="col-12">

                    <c:choose>
                        <c:when test="${message!=null}">

                            <div class="block_error " >
                                <p  >${message}</p>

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
                                <th>Tiêu Đề</th>
                                <th>Ảnh</th>
                                <th>Thể loại</th>
                                <th>Ngày tạo</th>

                                <th>Tùy Chọn</th>
                            </tr>
                        </thead>
                        <tbody>
                            <!-- Dữ liệu giả -->
                            <c:set  var="count" value="0"></c:set>
                            <c:forEach items="${listNews}" var="items">
                                <c:set  var="count" value="${count+1}"></c:set>

                            <tr>
                                <td>${count}</td>
                                <td>${items.title}</td>

                                <td><img src="${items.thumbnail}" alt="Image"
                                        style="width: 50px; height: 50px;"></td>
                                <td>
                                    <c:choose>
                                        <c:when test="${items.newsTypeID ==1}">Bài viết bình thường</c:when>
                                        <c:when test="${items.newsTypeID ==2}">Bài viết Quảng cáo</c:when>
                                        <c:otherwise>
                                            Không xác định
                                        </c:otherwise>
                                    </c:choose>
                                </td>

                                <td> </td>

                                <td>

                                    <a href="editArticlePage.jsp"><button class="btn btn-warning btn-sm"><i
                                                class="fa-solid fa-pen-to-square"></i></button></a>
                                    <button class="btn btn-danger btn-sm btn-delete"><i
                                            class="fa-solid fa-trash"></i></button>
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
    </div>


    <!-- Phần modal popup thông báo xác nhận xóa -->
    <!-- Modal xác nhận xóa -->
    <div class="modal fade" id="deleteModal" tabindex="-1" aria-labelledby="deleteModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="deleteModalLabel">Xác Nhận Xóa</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    Bạn có chắc chắn muốn xóa đơn hàng này không?
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Không</button>
                    <button type="button" class="btn btn-danger" id="confirmDeleteBtn">Đồng Ý</button>
                </div>
            </div>
        </div>
    </div>
    <!-- Phần modal popup thông báo xác nhận đơn hàng -->
    <!-- Modal xác nhận đơn hàng -->
    <div class="modal fade" id="confirmOrderModal" tabindex="-1" aria-labelledby="confirmOrderModalLabel"
        aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="confirmOrderModalLabel">Xác Nhận Đơn Hàng</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    Bạn có chắc chắn muốn xác nhận đơn hàng này không?
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Hủy</button>
                    <button type="button" class="btn btn-success" id="confirmOrderBtn">Xác Nhận</button>
                </div>
            </div>
        </div>
    </div>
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