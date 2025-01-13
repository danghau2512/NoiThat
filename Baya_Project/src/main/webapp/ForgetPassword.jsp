<%--
  Created by IntelliJ IDEA.
  User: PHAMTAI
  Date: 1/11/2025
  Time: 4:59 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quên mật khẩu</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css">
    <link rel="stylesheet" href="./assets/css/reset/reset.css">
    <link rel="stylesheet" href="./assets/fonts/stylesheet.css">
    <link rel="stylesheet" href="./assets/css/styles.css">
    <link rel="stylesheet" href="./assets/css/layout/backToTop.css">
    <link rel="stylesheet" href="./assets/css/pages/home.css">
    <link rel="stylesheet" href="./assets/css/layout/header.css">
    <link rel="stylesheet" href="./assets/css/layout/modal.css">
    <link rel="stylesheet" href="./assets/css/pages/login.css">
    <link rel="stylesheet" href="./assets/css/layout/footer.css">

    <link rel="stylesheet" href="./assets/css/pages/forgetPassword.css">

    <link rel="shortcut icon" href="./assets/images/favicons/favicon_logo.png" type="image/x-icon">
</head>

<style>
    .block_error {
        display: none;
        width: 100% !important;
        height: 40px !important;

        background-color: rgb(255, 206, 210) !important;
        align-content: center !important;
        justify-items: center !important;
    }

    .error_text {

        color: #dd2f2c;
    }
</style>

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

        <a href="cart.html"  class="header_item">
            <div class="item_box ">
                <i class="fa-solid fa-cart-shopping"></i>
            </div>
            <div class="item_content">
                <p>Giỏ hàng</p>
            </div>
        </a>

        <a href="login.html"  class="header_item">

            <div class="item_box ">
                <i class="fa-regular fa-user color-while"></i>
            </div>
            <div class="item_content">
                <p>Đăng nhập</p>
            </div>

        </a>
        <a href="storeAddress.html"  class="header_address ">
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
    <div class="form">
        <div class="block_img">
            <img src="./assets/images/logo/logo-baya.png" alt="img">
            <h1>Quên mật khẩu</h1>
            <br>

        </div>
        <div class="restore_text">
            <p>Hãy nhập số điện thoại/email của bạn để bắt đầu quá trình khôi phục mật khẩu</p>
        </div>
        <div class="block_error" id="block_error" >
            <p id="error_text"></p>
        </div>

        <form class="block_main" method="get" action="forgetPassword" onsubmit="return checkForm()">

            <p>SĐT/Email: </p>

            <input type="text" class="bg_form-input" placeholder="Nhập Email" name="email" id="email">


            <button class="btn_submit-form" >Tiếp tục</button>

        </form>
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
<script>

    function checkForm() {




        var email = document.getElementById('email').value;

        if ( !email.trim() ) {
            document.getElementById('block_error').style.display = 'flex'
            document.getElementById('error_text').innerHTML = 'Vui lòng nhập email'
            return false;
        }

        const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        if (!emailRegex.test(email)) {
            document.getElementById('block_error').style.display = 'flex';
            document.getElementById('error_text').innerHTML = 'Email không hợp lệ';
            return false
        }

        else {

            return true;
        }


    }
</script>

<script>
    function goToForgetPasswordContinue() {
        var url = "forgetPasswordContinue.html";
        window.location.href = url;
    }
</script>
<script src="./assets/js/modal.js"></script>

</body>

</html>
