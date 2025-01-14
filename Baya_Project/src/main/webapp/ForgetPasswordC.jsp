<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%--
  Created by IntelliJ IDEA.
  User: PHAMTAI
  Date: 1/13/2025
  Time: 12:06 PM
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
    <link rel="stylesheet" href="./assets/css/pages/login.css">
    <link rel="stylesheet" href="./assets/css/layout/footer.css">
    <link rel="stylesheet" href="./assets/css/layout/modal.css">
    <link rel="stylesheet" href="./assets/css/pages/fogetPassword.css">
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

        <a href="cart.html" target="_blank" class="header_item">
            <div class="item_box ">
                <i class="fa-solid fa-cart-shopping"></i>
            </div>
            <div class="item_content">
                <p>Giỏ hàng</p>
            </div>
        </a>

        <a href="login.html" target="_blank" class="header_item">

            <div class="item_box ">
                <i class="fa-regular fa-user color-while"></i>
            </div>
            <div class="item_content">
                <p>Đăng nhập</p>
            </div>

        </a>
        <a href="storeAddress.html" target="_blank" class="header_address ">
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
<c:choose>
    <c:when test="${message!= null}">
        <div class="block_error" id="block_error" style="display: block">
            <p >${message}</p>
        </div>
    </c:when>
    <c:otherwise>
        <div class="block_error" id="block_error" >
            <p id="error_text"></p>
        </div>
    </c:otherwise>
</c:choose>


        <form class="block_main" action="/confirmPassword" method="get" onsubmit="return checkForm()">


            <p>Nhập mật khẩu mới: </p>
            <input type="text" class="bg_form-input" placeholder="Nhập mật khẩu" id="password" name="password">
            <p>Nhập lại mật khẩu mới: </p>
            <input type="text" class="bg_form-input" placeholder="Nhập lại mật khẩu" id="passwordC"
                   name="passwordC">

            <button class="btn_submit-form">Hoàn tất </button>

        </form>


    </div>



</div>




</body>

<script>

    function checkForm() {

        var password = document.getElementById('password').value;
        var passwordContinue = document.getElementById('passwordC').value;


        if (!password.trim() || !passwordContinue.trim()) {
            document.getElementById('block_error').style.display = 'flex'
            document.getElementById('error_text').innerHTML = 'Các trường dữ liệu không được bỏ trống'
            return false;
        }
        if (password.length < 10) {
            document.getElementById('block_error').style.display = 'flex'
            document.getElementById('error_text').innerHTML = 'Mật khẩu phải ít nhất 10 kí tự'
            return false
        }

        if (password != passwordContinue) {
            document.getElementById('block_error').style.display = 'flex'
            document.getElementById('error_text').innerHTML = 'Mật khẩu không khớp. Vui lòng nhập lại'
            return false
        }
        else {

            return true;
        }

    }
</script>
<script src="./assets/js/modal.js"></script>

</html>
