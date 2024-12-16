
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%@ taglib prefix = "c" uri = "http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix = "f" uri = "http://java.sun.com/jsp/jstl/fmt" %>


<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Baya Checkout</title>
    <link href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://code.jquery.com/jquery-3.6.4.min.js"></script>

    <link rel="stylesheet" href="./assets/css/layout/basic.css">
    <link rel="stylesheet" href="./assets/css/reset/reset.css">
    <link rel="stylesheet" href="./assets/fonts/stylesheet.css">
    <link rel="stylesheet" href="./assets/css/pages/productDetail.css">
    <link rel="stylesheet" href="./assets/css/styles.css">
    <link rel="stylesheet" href="./assets/css/pages/form_checkout.css">
    <link rel="stylesheet" href="./assets/css/layout/header.css">
    <link rel="stylesheet" href="./assets/css/layout/breadcrumb.css">
    <link rel="stylesheet" href="./assets/css/pages/home.css">
    <link rel="stylesheet" href="./assets/css/layout/footer.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css">
    <link rel="stylesheet" href="./assets/css/layout/modal.css">

</head>

<body>

<div class="header">
    <div class="header_main">


        <div class="header_logo">
            <a href="index.html"><img src="./assets/images/logo/logo-final (3) (1).png" alt="logo"> </a>
        </div>
        <div href="" class="header_item item_category " onclick="openCategory()">

            <div class="item_box ">
                <i class="fa-solid fa-bars"></i>
            </div>
            <div class="item_content">
                <p>Danh mục</p>
            </div>

        </div>

        <div class="header_search">
            <button type="submit" class="search_box search_box_color">
                <i class="fa-solid fa-magnifying-glass"></i>

            </button>

            <input type="text" class="search_input " placeholder="Bạn tìm gì...">


        </div>

        <!-- item header -->

        <a href="cart.html" class="header_item">
            <div class="item_box ">
                <i class="fa-solid fa-cart-shopping"></i>
            </div>
            <div class="item_content">
                <p>Giỏ hàng</p>
            </div>
        </a>

        <a href="login.html" class="header_item">

            <div class="item_box ">
                <i class="fa-regular fa-user color-while"></i>
            </div>
            <div class="item_content">
                <p>Đăng nhập</p>
            </div>

        </a>
        <a href="storeAddress.html" class="header_address ">
            <div class="address_alpha">
                <div class="item_box ">
                    <i class="fa-solid fa-location-dot"></i>
                </div>
                <div class="item_content">
                    <p>Tp. Hồ Chí Minh</p>
                </div>
            </div>

            <div class="item_box address_beta ">
                <i class="fa-solid fa-angle-right"></i>
            </div>
        </a>


    </div>
</div>
<div class="body_home">
    <div class="main_container">

        <div class="breadcrumb">
            <ul>
                <li> <a href="">Giỏ hàng</a> </li>
                <li>/</li>
                <li><a href="">Thông tin giao hàng </a></li>
            </ul>
        </div>
        <div class=" ">


            <div class="row bg-while">
                <div class="col-md-7 form-infor-checkout">
                    <h4 class="infor-delivery-label">Thông tin giao hàng</h4>

                    <form>
                        <div class="input-group">
                            <label for="fullname">Họ và tên</label>
                            <input type="text" class="form-input-item" id="fullname" placeholder="Họ và tên"
                                   required>
                        </div>
                        <div class="row">
                            <div class="input-group col-md-6">
                                <label for="email">Email</label>
                                <input type="email" class="form-input-item" id="email" placeholder="Email" required
                                       onkeyup="checkErrorEmail()">
                                <span id="error_email"></span>
                            </div>
                            <div class="input-group col-md-6">
                                <label for="phone">Số điện thoại</label>
                                <input type="number" class="form-input-item" id="phone" placeholder="Số điện thoại"
                                       onkeyup="checkErrorPhone()" required>
                                <span id="error_phone"></span>
                            </div>
                        </div>
                        <div class="input-group">
                            <label for="address">Địa chỉ</label>
                            <input type="text" class="form-input-item" id="address" placeholder="Địa chỉ" required>
                        </div>

                        <div class=" note">
                            <label for="content-notes" class="bold">Ghi chú đơn hàng</label>
                            <textarea class="form-control" id="content-notes" rows="5"
                                      placeholder="Ghi chú đơn hàng..."></textarea>
                        </div>


                        <button type="submit" class="btn-default" onclick="goToMethodPayment()">Tiếp tục đến
                            phương
                            thức thanh toán</button>
                    </form>
                </div>


                <div class="col-md-5 order-summary">
                    <h4 class="bold">Giỏ hàng</h4>
                    <div class="product-item">

                        <img src="./assets/images/product/bawl.jpg" alt="Product Image">
                        <span class="des-name">Bát ăn cơm gốm sứ ANNE màu ngẫu nhiên H5.7xD11.3</span>

                        <span class="price">351,000₫</span>
                        <p class="quality">2</p>

                    </div>
                    <div class="product-item">

                        <img src="./assets/images/product/sofa.jpg" alt="Product Image">
                        <span class="des-name">Sofa ANNE màu ngẫu nhiên H2.5xD9.5</span>
                        <span class="price">24,000₫</span>
                        <p class="quality">5</p>
                    </div>

                    <div class="discount">
                        <label for="discount-code">Mã giảm giá</label>
                        <div class="input-group">
                            <input type="text" class="form-input-item" id="discount-code" placeholder="Mã giảm giá">

                            <span id="status-code" style="color: red;margin-top: 0.7rem;padding-left: 0.2rem">
                                <c:if test="${requestScope.status!=null}">
                                ${requestScope.status}
                                </c:if></span>
                            <button class="btn-default" type="button" onclick="checkValidCode()">Sử dụng</button>
                        </div>
                        <c:forEach var="v" items="${requestScope.vouchers}">

                            <div class="voucher-card">
                                <img src="./assets/images/favicons/discount.webp" alt="">
                                <div class="content-voucher">
                                    <p> Mã : <span class="bold">${v.getCode()}</span></p>
                                    <p>${v.getDescription()}</p>
                                    <p>Tối đa : ${v.getMaximumValue()} đ </p>

                                    <p>HSD : ${v.getEndDate()}</p>
                                </div>
                            </div>
                        </c:forEach>
                    </div>




                    <div class="summary">
                        <div class="summary-price">
                            <span>Tạm tính</span>
                            <span>375,000₫</span>
                        </div>
                        <div class="summary-ship">
                            <span>Phí vận chuyển</span>
                            <span>10,000₫</span>
                        </div>
                        <div class="summary-total">
                            <span>Tổng cộng</span>
                            <span class="price-detail"> 385,000₫</span>
                        </div>
                    </div>
                </div>


            </div>
            <!-- footer  -->

        </div>
    </div>


</div>
<div class="footer">
    <div class="footer-top">
        <div class="newsletter">
            <p>Đăng ký nhận tin</p>
            <div class="newsletter-input">
                <input type="email" placeholder="Nhập email của bạn">
                <button>ĐĂNG KÝ</button>
            </div>
        </div>
        <div class="social">
            <p>Kết nối với chúng tôi</p>
            <div class="social-icons">
                <a href="#"><i class="fab fa-facebook-f"></i></a>
                <a href="#"><i class="fab fa-youtube"></i></a>
            </div>
            <hr>
        </div>
    </div>
    <div class="footer-content">
        <div class="footer-column">
            <h3>CÔNG TY NỘI THẤT BAYA</h3>
            <ul>

                <li>Thương hiệu nội thất và trang trí hàng đầu Việt Nam, góp phần xây dựng thêm nhiều tổ ấm mỗi
                    ngày.
                </li>
                <li><i class="fa-solid fa-location-dot"></i> Tầng 08, Tòa nhà Pearl Plaza, Số 561A
                    Điện Biên
                    Phủ,
                    Phường 25, Quận Bình Thạnh, Thành phố Hồ
                    Chí Minh </li>
                <li><i class="fa-solid fa-phone"></i> 1900 63 64 76</li>
                <li><i class="fa-solid fa-envelope"></i> webshop@baya.vn</li>
            </ul>
        </div>
        <div class="footer-column">
            <h3>VỀ BAYA</h3>
            <ul>
                <li><a href="#"><i class="fa-solid fa-circle icon-small"></i>Giới thiệu</a></li>
                <li><a href="#"><i class="fa-solid fa-circle icon-small"></i>Liên hệ</a></li>
                <li><a href="#"><i class="fa-solid fa-circle icon-small"></i>Blog</a></li>
                <li><a href="#"><i class="fa-solid fa-circle icon-small"></i>Hệ thống cửa hàng</a></li>
            </ul>
        </div>
        <div class="footer-column">
            <h3>HỖ TRỢ KHÁCH HÀNG</h3>
            <ul>
                <li><a href="#"><i class="fa-solid fa-circle icon-small"></i>Câu hỏi thường gặp</a></li>
                <li><a href="#"><i class="fa-solid fa-circle icon-small"></i>Hướng dẫn đặt hàng</a></li>
                <li><a href="#"><i class="fa-solid fa-circle icon-small"></i>Mua hàng trả góp</a></li>
                <li><a href="#"><i class="fa-solid fa-circle icon-small"></i>Hướng dẫn thanh toán VNPAY-QR</a>
                </li>
            </ul>
        </div>
        <div class="footer-column">
            <h3>CHÍNH SÁCH</h3>
            <ul>
                <li><a href="#"><i class="fa-solid fa-circle icon-small "></i>Chính sách bảo hành</a></li>
                <li><a href="#"><i class="fa-solid fa-circle icon-small"></i>Chi phí vận chuyển</a></li>
                <li><a href="#"><i class="fa-solid fa-circle icon-small"></i>Chính sách đổi trả và hoàn tiền</a>
                </li>
                <li><a href="#"><i class="fa-solid fa-circle icon-small"></i>Chính sách vận chuyển</a></li>
                <li><a href="#"><i class="fa-solid fa-circle icon-small"></i>Các hình thức thanh toán</a></li>
                <li><a href="#"><i class="fa-solid fa-circle icon-small"></i>Chính sách bảo mật thông tin</a>
                </li>
            </ul>
        </div>
    </div>
    <div class="footer-bottom">
        <p>Copyright © 2024 Baya. Powered by Nhóm 1</p>
    </div>


</div>
<div class="modal" id="modal">
    <div class="modal_overlay" onclick="closeCategory()">

    </div>
    <div class="modal_body-category">
        <div class="top_menu">
            <ul>
                <li>
                    <div class="menu_category" data-category="phong-lam-viec">
                        <p>Phòng làm việc</p>
                        <i class="fa-solid fa-chevron-right"></i>
                    </div>
                </li>
                <li>
                    <div class="menu_category" data-category="phong-khach">
                        <p>Phòng khách</p>
                        <i class="fa-solid fa-chevron-right"></i>
                    </div>
                </li>
                <li>
                    <div class="menu_category" data-category="phong-ngu">
                        <p>Phòng ngủ</p>
                        <i class="fa-solid fa-chevron-right"></i>
                    </div>
                </li>
                <li>
                    <div class="menu_category" data-category="tu-bep">
                        <p>Tủ bếp</p>
                        <i class="fa-solid fa-chevron-right"></i>
                    </div>
                </li>
                <li>
                    <div class="menu_category" data-category="phong-an">
                        <p>Phòng ăn</p>
                        <i class="fa-solid fa-chevron-right"></i>
                    </div>
                </li>

            </ul>
        </div>

        <div class="sub_category_wrapper">
            <div class="category_list" id="phong-lam-viec">
                <a class="category-item" href="productSearch.html">

                    <img src="https://product.hstatic.net/200000065946/product/pro_nau_noi_that_moho_ghe_bdc5094c1d0a4520b209c54ea88e10ba_master.jpg"
                         alt="img">
                    <p>Bàn làm việc</p>

                </a>
                <a class="category-item" href="productSearch.html">

                    <img src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQG-buIdH3shs3NaAiqPwff0BSvhRDRVGKfaA&s"
                         alt="img">
                    <p>Ghế văn phòng</p>

                </a>
                <a class="category-item" href="productSearch.html">

                    <img src="https://product.hstatic.net/200000065946/product/pro_nau_noi_that_moho_ghe_bdc5094c1d0a4520b209c54ea88e10ba_master.jpg"
                         alt="img">
                    <p>Tủ-kệ</p>

                </a>


            </div>
            <div class="category_list" id="phong-khach">
                <a class="category-item" href="productSearch.html">

                    <img src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQG-buIdH3shs3NaAiqPwff0BSvhRDRVGKfaA&s"
                         alt="img">
                    <p>Ghế Sofa</p>

                </a>
                <a class="category-item" href="productSearch.html">

                    <img src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQG-buIdH3shs3NaAiqPwff0BSvhRDRVGKfaA&s"
                         alt="img">
                    <p>Bàn </p>

                </a>
            </div>
            <div class="category_list" id="phong-ngu">

            </div>
            <div class="category_list" id="tu-bep">

            </div>
            <div class="category_list" id="phong-an">

            </div>
        </div>
    </div>
</div>

<script src="assets/js/cart.js"></script>

<script>

    function goToMethodPayment() {
        var url = "method_payment.html";
        window.location.href = url;
    }
</script>
</body>
<script src="./assets/js/modal.js"></script>
<script src="./assets/js/check-valid.js"></script>
<script>

     function checkValidCode(){



         var discountCode = $('#discount-code').val();
         var error = $('#status-code');

         if(discountCode=='')
         {
             error.text("Vui lòng nhập mã giảm giá");
             return;
         }


         fetch('/Baya_Project/voucher?code='+discountCode, {
             method: 'GET',
             headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
         })
             .then(response => {
                 return response.json();
             })
             .then(data => {
                 error.text(data.status);
             })
             .catch(error => console.error('Error:', error));
     }
</script>
<script src="./assets/js/check-valid-form-checkout.js"></script>


</html>
