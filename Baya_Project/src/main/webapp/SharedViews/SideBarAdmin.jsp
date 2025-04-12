<%--
  Created by IntelliJ IDEA.
  User: PHAMTAI
  Date: 1/5/2025
  Time: 9:18 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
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
            <a href="userPage" class="sidebar-link d-flex gap-3">
                <i class="fa-solid fa-person"></i>
                <div>Danh Sách Người Dùng</div>
            </a>
        </li>
        <li class="sidebar-item">
            <a href="ListProductAdmin" class="sidebar-link d-flex gap-3 ">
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
            <a href="categoryAdmin" class="sidebar-link d-flex gap-3">
                <i class="fa-solid fa-newspaper"></i>
                <div>Quản lí danh mục</div>
            </a>
        </li>

        <!-- databstoggle: collapse như bảng điều khiển để chỉ định mở/đóng phần tử khác
            collapsed: ẩn menu con
            collapse: đặt ở menu con để ẩn nó, khi ấp vào lớp này sẽ xóa để hiển thị ra
            data-bs-parent="#sidebar": nó quy định chỉ có 1 menu được mở ở trong sidebar nếu mở 1 cái all cái đóng lại.
            -->

        </li>
        <li class="sidebar-item">
            <a href="promotionPage.jsp" class="sidebar-link d-flex gap-3">
                <i class="fa-solid fa-gift"></i>
                <div>Danh Sách Khuyến Mãi</div>
            </a>
        </li>
        <li class="sidebar-item">
            <a href="/newsPage" class="sidebar-link d-flex gap-3" >
                <i class="fa-solid fa-newspaper"></i>
                <div>Danh Sách Tin Tức</div>
            </a>
        </li>
        <li class="sidebar-item">
            <a href="/contactAd" class="sidebar-link d-flex gap-3">
                <i class="fa-solid fa-envelope"></i>
                <div>Quản lí liên hệ</div>
            </a>
        </li>
        <li class="sidebar-item">
            <a href="/comments" class="sidebar-link d-flex gap-3">
                <i class="fa-solid fa-comments"></i>
                <div>Quản lí bình luận</div>
            </a>
        </li>
        <li class="sidebar-item">
            <a href="/logs" class="sidebar-link d-flex gap-3">
                <i class="fa-solid fa-clock-rotate-left"></i>
                <div>Nhật Ký Hoạt Động</div>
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