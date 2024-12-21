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
        <!-- phần main -->
        <div class="container orders-container">
            <div class="row">
                <nav aria-label="breadcrumb" class="orders-breadcrumb">
                    <ul class="breadcrumb">
                        <li class="breadcrumb-item"><a href="adminPage.html"><i class="fa-solid fa-house "
                                    style="margin:2px ;"></i>Tổng Quan</a></li>

                        <li class="breadcrumb-item active" aria-current="page"> <i
                                class="fa-solid fa-file-invoice-dollar" style="margin:2px ;"></i>Danh Sách Đơn Hàng</li>
                    </ul>
                </nav>
            </div>
            <!-- phần header -->
            <div class="row header-list">
                <div class="col-md-4 left-header">
                    <div class="col-12">
                        <div class="name-table">Danh Sách Đơn Hàng</div>
                        <div class="d-flex quantity-container">
                            <div class="" style="font-size: 1.2rem; font-weight: bold;">Số Lượng:</div>
                            <div class="quantity-item badge bg-success">100</div>
                            <div>Đơn Hàng</div>
                        </div>
                    </div>
                </div>
                <div class="col-md-8 right-header">
                    <div class="d-flex">
                        <div class="dropdown sort-container justify-content-between align-items-center">
                            <div class="d-flex">
                                <div class="pt-1">Sắp Xếp Theo:</div>
                                <button class="btn btn-sortlist" type="button" style="" id="dropdownMenuButton"
                                    data-bs-toggle="dropdown" aria-expanded="false">
                                    <i class="fa-solid fa-sort"></i>
                                </button>
                                <ul class="dropdown-menu" aria-labelledby="dropdownMenuButton">
                                    <li><a class="dropdown-item" href="#" data-sort="asc">Mặc định</a></li>
                                    <li><a class="dropdown-item" href="#" data-sort="desc">Ngày đặt gần nhất</a></li>
                                    <li><a class="dropdown-item" href="#" data-sort="asc">Giá từ cao đến thấp</a></li>
                                </ul>
                            </div>

                        </div>

                        <form class="d-flex search-container">
                            <input class="form-control custom-search me-2" type="search" placeholder="Tìm kiếm..."
                                aria-label="Search">
                            <button class="btn btn-search" type="submit"><i
                                    class="fa-solid fa-magnifying-glass"></i></button>
                        </form>
                    </div>

                </div>
            </div>
            <!-- Hai nút thêm và xem sản phẩm đã xóa -->
            <div class="row button-center-container">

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
                    <table class="table table-bordered table-striped">
                        <thead class="table-dark">
                            <tr>
                                <th>STT</th>
                                <th>Khách Hàng</th>
                                <th>Ngày Đặt</th>
                                <th>Địa Chỉ Giao</th>
                                <th>Tên sản phẩm</th>
                                <th>Thành Tiền</th>
                                <th>Trạng Thái ĐH</th>
                                <th>Tùy Chọn</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td>1</td>
                                <td>Nguyễn Văn A</td>
                                <td>2024-11-25</td>
                                <td>Hà Nội, Việt Nam</td>
                                <td>Ghế sofa phòng khách</td>
                                <td>5,000,000 VND</td>
                                <td><span class="badge bg-secondary">Chờ xác nhận</span></td>
                                <td>
                                    <button class="btn btn-success btn-sm" data-bs-toggle="modal"
                                        data-bs-target="#confirmOrderModal"><i class="fa-solid fa-check"></i></button>
                                    <a href="detailOrderPage.jsp"><button class="btn btn-info btn-sm"><i
                                                class="fa-solid fa-circle-info"></i></button></a>
                                    <a href="editOrderPage.jsp"><button class="btn btn-warning btn-sm"><i
                                                class="fa-solid fa-pen-to-square"></i></button></a>
                                    <button class="btn btn-danger btn-sm btn-delete"><i
                                            class="fa-solid fa-trash"></i></button>
                                </td>
                            </tr>
                            <tr>
                                <td>2</td>
                                <td>Trần Thị B</td>
                                <td>2024-11-24</td>
                                <td>TP.HCM, Việt Nam</td>
                                <td>Bàn ăn 6 ghế</td>
                                <td>4,200,000 VND</td>
                                <td><span class="badge bg-secondary">Chờ xác nhận</span></td>
                                <td>
                                    <button class="btn btn-success btn-sm" data-bs-toggle="modal"
                                        data-bs-target="#confirmOrderModal"><i class="fa-solid fa-check"></i></button>
                                    <a href="detailOrderPage.jsp"><button class="btn btn-info btn-sm"><i
                                                class="fa-solid fa-circle-info"></i></button></a>
                                    <a href="editOrderPage.jsp"><button class="btn btn-warning btn-sm"><i
                                                class="fa-solid fa-pen-to-square"></i></button></a>
                                    <button class="btn btn-danger btn-sm btn-delete"><i
                                            class="fa-solid fa-trash"></i></button>
                                </td>
                            </tr>
                            <tr>
                                <td>3</td>
                                <td>Phạm Minh C</td>
                                <td>2024-11-23</td>
                                <td>Đà Nẵng, Việt Nam</td>
                                <td>Giường ngủ gỗ tự nhiên</td>
                                <td>7,800,000 VND</td>
                                <td><span class="badge" style="background-color: rgb(18, 245, 147);">Đã giao</span></td>
                                <td>
                                    <a href="detailOrderPageSuccess.jsp"><button class="btn btn-info btn-sm"><i
                                                class="fa-solid fa-circle-info"></i></button></a>
                                </td>
                            </tr>
                            <tr>
                                <td>4</td>
                                <td>Lê Thị D</td>
                                <td>2024-11-22</td>
                                <td>Cần Thơ, Việt Nam</td>
                                <td>Tủ quần áo 4 cánh</td>
                                <td>3,500,000 VND</td>
                                <td><span class="badge" style="background-color: rgb(18, 245, 147);">Đã giao</span></td>
                                <td>
                                    <a href="detailOrderPageSuccess.jsp"><button class="btn btn-info btn-sm"><i
                                                class="fa-solid fa-circle-info"></i></button></a>
                                </td>
                            </tr>
                            <tr>
                                <td>5</td>
                                <td>Nguyễn Thị E</td>
                                <td>2024-11-21</td>
                                <td>Hà Nội, Việt Nam</td>
                                <td>Kệ tivi phòng khách</td>
                                <td>2,200,000 VND</td>
                                <td><span class="badge bg-secondary">Chờ xác nhận</span></td>
                                <td>
                                    <button class="btn btn-success btn-sm" data-bs-toggle="modal"
                                        data-bs-target="#confirmOrderModal"><i class="fa-solid fa-check"></i></button>
                                    <a href="detailOrderPage.jsp"><button class="btn btn-info btn-sm"><i
                                                class="fa-solid fa-circle-info"></i></button></a>
                                    <a href="editOrderPage.jsp"><button class="btn btn-warning btn-sm"><i
                                                class="fa-solid fa-pen-to-square"></i></button></a>
                                    <button class="btn btn-danger btn-sm btn-delete"><i
                                            class="fa-solid fa-trash"></i></button>
                                </td>
                            </tr>
                            <tr>
                                <td>6</td>
                                <td>Vũ Minh G</td>
                                <td>2024-11-20</td>
                                <td>TP.HCM, Việt Nam</td>
                                <td>Ghế ăn hiện đại</td>
                                <td>1,200,000 VND</td>
                                <td><span class="badge bg-secondary">Chờ xác nhận</span></td>
                                <td>
                                    <button class="btn btn-success btn-sm" data-bs-toggle="modal"
                                        data-bs-target="#confirmOrderModal"><i class="fa-solid fa-check"></i></button>
                                    <a href="detailOrderPage.jsp"><button class="btn btn-info btn-sm"><i
                                                class="fa-solid fa-circle-info"></i></button></a>
                                    <a href="editOrderPage.jsp"><button class="btn btn-warning btn-sm"><i
                                                class="fa-solid fa-pen-to-square"></i></button></a>
                                    <button class="btn btn-danger btn-sm btn-delete"><i
                                            class="fa-solid fa-trash"></i></button>
                                </td>
                            </tr>
                            <tr>
                                <td>7</td>
                                <td>Trần Tiến H</td>
                                <td>2024-11-19</td>
                                <td>Đà Nẵng, Việt Nam</td>
                                <td>Tủ sách gỗ cao cấp</td>
                                <td>1,800,000 VND</td>
                                <td><span class="badge bg-primary">Chờ giao hàng</span></td>
                                <td>
                                    <button class="btn btn-success btn-sm" data-bs-toggle="modal"
                                        data-bs-target="#confirmOrderModal"><i class="fa-solid fa-check"></i></button>
                                    <a href="detailOrderPage.jsp"><button class="btn btn-info btn-sm"><i
                                                class="fa-solid fa-circle-info"></i></button></a>
                                    <a href="editOrderPage.jsp"><button class="btn btn-warning btn-sm"><i
                                                class="fa-solid fa-pen-to-square"></i></button></a>
                                    <button class="btn btn-danger btn-sm btn-delete"><i
                                            class="fa-solid fa-trash"></i></button>
                                </td>
                            </tr>
                            <tr>
                                <td>8</td>
                                <td>Nguyễn Thiên I</td>
                                <td>2024-11-18</td>
                                <td>Cần Thơ, Việt Nam</td>
                                <td>Bàn trà phòng khách</td>
                                <td>1,500,000 VND</td>
                                <td><span class="badge" style="background-color: rgb(18, 245, 147);">Đã giao</span></td>
                                <td>
                                    <a href="detailOrderPageSuccess.jsp"><button class="btn btn-info btn-sm"><i
                                                class="fa-solid fa-circle-info"></i></button></a>
                                </td>
                            </tr>
                            <tr>
                                <td>9</td>
                                <td>Lê Quốc J</td>
                                <td>2024-11-17</td>
                                <td>Hà Nội, Việt Nam</td>
                                <td>Giường ngủ đôi</td>
                                <td>6,500,000 VND</td>
                                <td><span class="badge bg-primary">Chờ giao hàng</span></td>
                                <td>

                                    <button class="btn btn-success btn-sm" data-bs-toggle="modal"
                                        data-bs-target="#confirmOrderModal"><i class="fa-solid fa-check"></i></button>
                                    <a href="detailOrderPage.jsp"><button class="btn btn-info btn-sm"><i
                                                class="fa-solid fa-circle-info"></i></button></a>
                                    <a href="editOrderPage.jsp"><button class="btn btn-warning btn-sm"><i
                                                class="fa-solid fa-pen-to-square"></i></button></a>
                                    <button class="btn btn-danger btn-sm btn-delete"><i
                                            class="fa-solid fa-trash"></i></button>
                                </td>
                            </tr>
                            <tr>
                                <td>10</td>
                                <td>Trương Minh K</td>
                                <td>2024-11-16</td>
                                <td>TP.HCM, Việt Nam</td>
                                <td>Ghế lounge cao cấp</td>
                                <td>3,000,000 VND</td>
                                <td><span class="badge bg-secondary">Chờ xác nhận</span></td>
                                <td>
                                    <button class="btn btn-success btn-sm" data-bs-toggle="modal"
                                        data-bs-target="#confirmOrderModal"><i class="fa-solid fa-check"></i></button>
                                    <a href="detailOrderPage.jsp"><button class="btn btn-info btn-sm"><i
                                                class="fa-solid fa-circle-info"></i></button></a>
                                    <a href="editOrderPage.jsp"><button class="btn btn-warning btn-sm"><i
                                                class="fa-solid fa-pen-to-square"></i></button></a>
                                    <button class="btn btn-danger btn-sm btn-delete"><i
                                            class="fa-solid fa-trash"></i></button>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>
            <div class="row pagination-container">
                <div class="col-md-6 pagination-left">

                </div>
                <div class="col-md-6 pagination-right d-flex justify-content-end">
                    <table>
                        <tr>
                            <td colspan="10">
                                <nav aria-label="Page navigation">
                                    <ul class="pagination justify-content-end pagination-menu">
                                        <li class="page-item"><a class="page-link" href="#">Trước</a></li>
                                        <li class="page-item"><a class="page-link" href="#">1</a></li>
                                        <li class="page-item"><a class="page-link" href="#">2</a></li>
                                        <li class="page-item"><a class="page-link" href="#">3</a></li>
                                        <li class="page-item"><a class="page-link" href="#">Sau</a></li>
                                    </ul>
                                </nav>
                            </td>
                        </tr>
                    </table>
                </div>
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
</body>

</html>