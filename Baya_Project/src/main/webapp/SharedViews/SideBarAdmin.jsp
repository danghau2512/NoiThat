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
            <a href="/admin/dashboards/view/dashboards_view">Admin </a>
        </div>
    </div>
    <ul class="sidebar-nav">
        <li class="sidebar-item ">
            <a href="/admin/dashboards/view/dashboards_view" class="sidebar-link d-flex gap-3">
                <i class="fa-solid fa-house"></i>
                <div>Tổng Quan</div>
            </a>
        </li>
        <li class="sidebar-item ">
            <a href="/admin/users/view" class="sidebar-link d-flex gap-3">
                <i class="fa-solid fa-person"></i>
                <div>Quản lí tài khoản cho khách hàng</div>
            </a>
        </li>
        <li class="sidebar-item">
            <a href="categoryAdmin" class="sidebar-link d-flex gap-3">
                <i class="fa-solid fa-user-shield"></i>
                <div>Phân quyền người quản trị</div>
            </a>
        </li>
        <li class="sidebar-item">
            <a href="categoryAdmin" class="sidebar-link d-flex gap-3">
                <i class="fa-solid fa-lock"></i>
                <div>Quản lí các quyền</div>
            </a>
        </li>
        <li class="sidebar-item">
            <a href="ListProductAdmin" class="sidebar-link d-flex gap-3 ">
                <i class="fa-solid fa-chair"></i>
                <div>Danh Sách Sản Phẩm </div>
            </a>
        </li>
        <li class="sidebar-item">
            <a href="/admin/orders/view/order_view" class="sidebar-link d-flex gap-3">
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

        <li class="nav-item">
            <a class="nav-link" data-bs-toggle="collapse" href="#form-elements" aria-expanded="false" aria-controls="form-elements">
                <i class="icon-columns menu-icon"></i>
                <span class="menu-title">Quản lí người dùng</span>
                <i class="menu-arrow"></i>
            </a>
            <div class="collapse" id="form-elements">
                <ul class="nav flex-column sub-menu">
                    <li class="nav-item"><a class="nav-link" href="./pages/forms/basic_elements.html">Basic Elements</a></li>
                    <li class="nav-item"><a class="nav-link" href="./pages/forms/advanced_elements.html">Advanced Elements</a>
                    </li>
                    <li class="nav-item"><a class="nav-link" href="./pages/forms/validation.html">Validation</a></li>
                    <li class="nav-item"><a class="nav-link" href="./pages/forms/wizard.html">Wizard</a></li>
                </ul>
            </div>
        </li>



        <li class="sidebar-item">
            <a href="/admin/inventories/view/stock-receipt-admin" class="sidebar-link d-flex gap-3">
                <i class="fa-solid fa-file-import"></i>
                <div>Quản lí Nhập Kho</div>
            </a>
        </li>

        <li class="sidebar-item">
            <a href="/admin/dispatches/view/stock-issue-admin" class="sidebar-link d-flex gap-3">
                <i class="fa-solid fa-file-export"></i>
                <div>Quản lí Xuất kho</div>
            </a>
        </li>
        <li class="sidebar-item">
            <a href="/admin/warehouseHistories/view/inventoryHistory" class="sidebar-link d-flex gap-3">
                <i class="fa-solid fa-clock-rotate-left"></i>
                <div>Lịch sử kho hàng</div>
            </a>
        </li>



        </li>
        <li class="sidebar-item">
            <a href="/admin/promotions/view/promotion_view" class="sidebar-link d-flex gap-3">
                <i class="fa-solid fa-gift"></i>
                <div>Danh Sách Khuyến Mãi</div>
            </a>
        </li>
        <li class="sidebar-item">
            <a href="newsPage.jsp" class="sidebar-link d-flex gap-3" >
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
            <a href="/admin/comments/view/comments" class="sidebar-link d-flex gap-3">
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
            <a href="logoutAD" class="sidebar-link d-flex gap-3" id="btn-logout">
                <i class="fa-solid fa-right-from-bracket"></i>
                <div>Đăng Xuất</div>
            </a>
        </li>
    </ul>
</aside>