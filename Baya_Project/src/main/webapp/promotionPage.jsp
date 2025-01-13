<!DOCTYPE html>
<html lang="vi">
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

        <link rel="stylesheet" href="//cdn.datatables.net/2.1.8/css/dataTables.dataTables.min.css">
        <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.1.0/jquery.min.js"></script>
        <script type="text/javascript" src="https://cdn.datatables.net/1.10.16/js/jquery.dataTables.min.js"></script>


        <!-- css data table -->
        <link rel="stylesheet" href="https://cdn.datatables.net/1.13.6/css/dataTables.bootstrap5.min.css">
        <script src="https://cdn.datatables.net/1.13.6/js/dataTables.bootstrap5.min.js"></script>



    </head>
    

<body>
    <div class="wrapper">
        <jsp:include page="SharedViews/SideBarAdmin.jsp" />

        <!-- Phần chính -->
        <div class="container promotions-container">
            <div class="row">
                <nav aria-label="breadcrumb" class="promotionspage-breadcrumb">
                    <ul class="breadcrumb">
                        <li class="breadcrumb-item"><a href="adminPage.html"><i class="fa-solid fa-house" style="margin:2px;"></i>Tổng Quan</a></li>
                        <li class="breadcrumb-item active" aria-current="page"><i class="fa-solid fa-gift" style="margin:2px;"></i>Danh Sách Khuyến Mãi</li>
                    </ul>
                </nav>
            </div>

            <!-- Header -->


            <!-- Nút thêm và xem khuyến mãi đã xóa -->
            <div class="row button-center-container">
                <div class="col-md-6 button-left">
                    <button class="btn btn-light btn-primary" id="btn-add"><a href="createPromotionPage.jsp" style="color: #fff;">Tạo Khuyến Mãi</a></button>
                </div>
            </div>

            <!-- Bảng danh sách khuyến mãi -->
            <div class="row table-container">
                <div class="col-12">
                    <table class="table table-bordered table-striped" id="list">
                        <thead class="table-dark">
                            <tr>
                                <th>STT</th>
                                <th>Mã Khuyến Mãi</th>
                                <th>Tên Khuyến Mãi</th>
                                <th>Mô Tả</th> <!-- Thêm cột Mô Tả -->
                                <th>Ngày Bắt Đầu</th>
                                <th>Ngày Kết Thúc</th>
                                <th>Giảm Giá</th>
                                <th>Tùy Chọn</th>
                            </tr>
                        </thead>
                        <tbody>
                            <!-- 10 Khuyến mãi với mã khuyến mãi ảo -->
                            <tr>
                                <td>1</td>
                                <td>KM001</td>
                                <td>Giảm Giá Mùa Hè</td>
                                <td>Khuyến mãi đặc biệt cho mùa hè, giảm giá các sản phẩm mùa hè.</td> <!-- Mô tả -->
                                <td>01/06/2024</td>
                                <td>30/06/2024</td>
                                <td>7.000.000</td>
                                <td>
                                    <a href="editPromotionPage.jsp"><button class="btn btn-warning btn-sm"><i class="fa-solid fa-pen-to-square"></i></button></a>
                                    <button class="btn btn-danger btn-sm btn-delete"><i class="fa-solid fa-trash"></i></button>
                                </td>
                            </tr>
                            <tr>
                                <td>2</td>
                                <td>KM002</td>
                                <td>Khuyến Mãi Tết Nguyên Đán</td>
                                <td>Giảm giá đặc biệt nhân dịp Tết Nguyên Đán, áp dụng cho tất cả sản phẩm.</td> <!-- Mô tả -->
                                <td>01/01/2024</td>
                                <td>31/01/2024</td>
                                <td>15%</td>
                                <td>
                                    <a href="editPromotionPage.jsp"><button class="btn btn-warning btn-sm"><i class="fa-solid fa-pen-to-square"></i></button></a>
                                    <button class="btn btn-danger btn-sm btn-delete"><i class="fa-solid fa-trash"></i></button>
                                </td>
                            </tr>
                            <tr>
                                <td>3</td>
                                <td>KM003</td>
                                <td>Giảm Giá Sinh Nhật</td>
                                <td>Giảm giá nhân dịp sinh nhật, áp dụng cho các sản phẩm nổi bật.</td> <!-- Mô tả -->
                                <td>01/03/2024</td>
                                <td>31/03/2024</td>
                                <td>25%</td>
                                <td>
                                    <a href="editPromotionPage.jsp"><button class="btn btn-warning btn-sm"><i class="fa-solid fa-pen-to-square"></i></button></a>
                                    <button class="btn btn-danger btn-sm btn-delete"><i class="fa-solid fa-trash"></i></button>
                                </td>
                            </tr>
                            <tr>
                                <td>4</td>
                                <td>KM004</td>
                                <td>Giảm Giá Sinh Viên</td>
                                <td>Khuyến mãi đặc biệt dành cho sinh viên, giảm giá cho các mặt hàng học tập.</td> <!-- Mô tả -->
                                <td>01/05/2024</td>
                                <td>31/05/2024</td>
                                <td>10%</td>
                                <td>
                                    <a href="editPromotionPage.jsp"><button class="btn btn-warning btn-sm"><i class="fa-solid fa-pen-to-square"></i></button></a>
                                    <button class="btn btn-danger btn-sm btn-delete"><i class="fa-solid fa-trash"></i></button>
                                </td>
                            </tr>
                            <tr>
                                <td>5</td>
                                <td>KM005</td>
                                <td>Khuyến Mãi Đầu Năm</td>
                                <td>Giảm giá đặc biệt đầu năm, áp dụng cho tất cả các sản phẩm trong cửa hàng.</td> <!-- Mô tả -->
                                <td>01/01/2024</td>
                                <td>15/01/2024</td>
                                <td>30%</td>
                                <td>
                                    <a href="editPromotionPage.jsp"><button class="btn btn-warning btn-sm"><i class="fa-solid fa-pen-to-square"></i></button></a>
                                    <button class="btn btn-danger btn-sm btn-delete"><i class="fa-solid fa-trash"></i></button>
                                </td>
                            </tr>
                            <tr>
                                <td>6</td>
                                <td>KM006</td>
                                <td>Giảm Giá Giáng Sinh</td>
                                <td>Khuyến mãi dịp Giáng Sinh, giảm giá lên đến 50% cho các sản phẩm mùa lễ hội.</td> <!-- Mô tả -->
                                <td>01/12/2024</td>
                                <td>31/12/2024</td>
                                <td>50%</td>
                                <td>
                                    <a href="editPromotionPage.jsp"><button class="btn btn-warning btn-sm"><i class="fa-solid fa-pen-to-square"></i></button></a>
                                    <button class="btn btn-danger btn-sm btn-delete"><i class="fa-solid fa-trash"></i></button>
                                </td>
                            </tr>
                            <tr>
                                <td>7</td>
                                <td>KM007</td>
                                <td>Giảm Giá Tết Trung Thu</td>
                                <td>Giảm giá sản phẩm đặc biệt cho Tết Trung Thu, áp dụng cho các mặt hàng bánh trung thu.</td> <!-- Mô tả -->
                                <td>01/09/2024</td>
                                <td>30/09/2024</td>
                                <td>10%</td>
                                <td>
                                    <a href="editPromotionPage.jsp"><button class="btn btn-warning btn-sm"><i class="fa-solid fa-pen-to-square"></i></button></a>
                                    <button class="btn btn-danger btn-sm btn-delete"><i class="fa-solid fa-trash"></i></button>
                                </td>
                            </tr>
                            <tr>
                                <td>8</td>
                                <td>KM008</td>
                                <td>Khuyến Mãi Black Friday</td>
                                <td>Giảm giá cực lớn nhân dịp Black Friday, lên đến 40% cho các mặt hàng công nghệ.</td> <!-- Mô tả -->
                                <td>01/11/2024</td>
                                <td>30/11/2024</td>
                                <td>40%</td>
                                <td>
                                    <a href="editPromotionPage.jsp"><button class="btn btn-warning btn-sm"><i class="fa-solid fa-pen-to-square"></i></button></a>
                                    <button class="btn btn-danger btn-sm btn-delete"><i class="fa-solid fa-trash"></i></button>
                                </td>
                            </tr>
                            <tr>
                                <td>9</td>
                                <td>KM009</td>
                                <td>Giảm Giá Lễ Quốc Khánh</td>
                                <td>Khuyến mãi đặc biệt trong dịp lễ Quốc Khánh, giảm giá cho các sản phẩm quà tặng.</td> <!-- Mô tả -->
                                <td>01/09/2024</td>
                                <td>03/09/2024</td>
                                <td>5%</td>
                                <td>
                                    <a href="editPromotionPage.jsp"><button class="btn btn-warning btn-sm"><i class="fa-solid fa-pen-to-square"></i></button></a>
                                    <button class="btn btn-danger btn-sm btn-delete"><i class="fa-solid fa-trash"></i></button>
                                </td>
                            </tr>
                            <tr>
                                <td>10</td>
                                <td>KM010</td>
                                <td>Giảm Giá Mua 1 Tặng 1</td>
                                <td>Khuyến mãi Mua 1 Tặng 1, áp dụng cho tất cả sản phẩm trong cửa hàng.</td> <!-- Mô tả -->
                                <td>01/06/2024</td>
                                <td>30/06/2024</td>
                                <td>100%</td>
                                <td>
                                    <a href="editPromotionPage.jsp"><button class="btn btn-warning btn-sm"><i class="fa-solid fa-pen-to-square"></i></button></a>
                                    <button class="btn btn-danger btn-sm btn-delete"><i class="fa-solid fa-trash"></i></button>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                    
                </div>
            </div>

        </div>
    </div>
    <script>
        $(document).ready(function () {
            $('#list').DataTable();
        });
    </script>
<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.6/dist/umd/popper.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script src="assets/js/scriptAdmin.js"></script>
</body>

</html>
