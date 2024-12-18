<%@ page import="com.baya.baya_project.Model.User" %><%--
  Created by IntelliJ IDEA.
  User: PHAMTAI
  Date: 12/12/2024
  Time: 9:45 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<div class="header">
    <% User user = (User) session.getAttribute("user"); %>
    <div class="header_main">


        <div class="header_logo">
            <a href="/home"><img src="./assets/images/logo/logo-final (3) (1).png" alt="logo"> </a>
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

        <a href="cart" class="header_item">
            <div class="item_box ">
                <i class="fa-solid fa-cart-shopping"></i>
            </div>
            <div class="item_content">
                <p>Giỏ hàng</p>
            </div>
        </a>
        <%
            if (user != null) {

        %>
        <a href="login.jsp" class="header_item">

            <div class="item_box ">
                <i class="fa-regular fa-user color-while"></i>
            </div>

            <div class="item_content">
                <p><%= user.getFullName()%>
                </p>
            </div>


        </a>
        <% } else {

        %>
        <a href="login.jsp" class="header_item">

            <div class="item_box ">
                <i class="fa-regular fa-user color-while"></i>
            </div>

            <div class="item_content">
                <p>Đăng nhập</p>
            </div>


        </a>
        <%} %>
        <a href="storeAddress.jsp" class="header_address ">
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