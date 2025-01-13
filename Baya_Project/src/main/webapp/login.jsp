<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%--
  Created by IntelliJ IDEA.
  User: PHAMTAI
  Date: 12/11/2024
  Time: 10:45 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng nhập</title>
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
    <div class="form">
        <div class="block_img">
            <img src="./assets/images/logo/logo-baya.png" alt="img">
            <h1>Đăng nhập</h1>
        </div>

         <div class="block_login">
            <a href="https://accounts.google.com/o/oauth2/auth?scope=email profile openid

&redirect_uri=http://localhost:8080/loginGoogleHandler

&response_type=code

&client_id=819070432768-gc11ucpgo2vd5lm4oe0loap8tsg4qlrq.apps.googleusercontent.com

&approval_prompt=force" class="login-gg">
                <img class="" src="./assets/images/logo/google-logo.png" alt="logo-google">
                <p>Google</p>
            </a>
            <a href="https://www.facebook.com/v20.0/dialog/oauth?
client_id=1107088940891688

&redirect_uri=http://localhost:8080/loginFacebookHandler" class="login-fb">
                <img class="" src="./assets/images/logo/facebook-logo.webp" alt="logo-google">
                <p>Facebook</p>
            </a>
        </div>
        <div class="block_line-through">

<%--            <p>hoặc</p>--%>
            <hr>
        </div>
        <form class="block_main" action="login" method="get" onsubmit="return checkForm()">
            <c:choose>
                <c:when test="${message!=null}">
                  <c:choose>
                      <c:when test="${message eq 'Đăng kí thành công'}">
                          <div class="block_error" id="block_error" style="display: block; background-color: rgb(42, 131, 233)">
                              <p style="color: #fff">${message}</p>
                          </div>
                      </c:when>
                     <c:otherwise>

                     </c:otherwise>
                  </c:choose>
                    <div class="block_error" id="block_error" style="display: block">
                        <p >${message}</p>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="block_error" id="block_error">
                        <p id="error_text"  style="color: #dd2f2c"></p>
                    </div>
                </c:otherwise>
            </c:choose>


            <p>Email: </p>
            <input type="email" class="bg_form-input" placeholder="Nhập email" name="email" id="email">

            <p>Mật khẩu: </p>

            <input type="password" class="bg_form-input" placeholder="Nhập mật khẩu" name="password" id="password">
            <a href="forgetPassword.html" class="forget-password">
                <p>Quên mật khẩu?</p>
            </a>
            <button class="btn_submit-form">Đăng nhập</button>

            <div class="form_links">

                <p>Bạn chưa có tài khoản? <a href="signUp.jsp">Đăng ký ngay</a></p>

            </div>
        </form>
    </div>


</div>

<script>

    function checkForm() {

        var password = document.getElementById('password').value;

        var email = document.getElementById('email').value;

        if (!email.trim() || !password.trim() ) {
            document.getElementById('block_error').style.display = 'flex'
            document.getElementById('error_text').innerHTML = 'Các trường dữ liệu không được bỏ trống'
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

</body>
<script src="./assets/js/modal.js"></script>

</html>