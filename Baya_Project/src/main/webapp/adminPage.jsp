<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html
<html lang="en">

<head>
    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <meta name="description" content="Responsive Admin &amp; Dashboard Template based on Bootstrap 5">
    <meta name="author" content="AdminKit">
    <meta name="keywords"
          content="adminkit, bootstrap, bootstrap 5, admin, dashboard, template, responsive, css, sass, html, theme, front-end, ui kit, web">

    <%--    <link rel="preconnect" href="https://fonts.gstatic.com">--%>
    <link rel="shortcut icon" href="img/icons/icon-48x48.png"/>

    <link rel="canonical" href="https://demo-basic.adminkit.io/"/>
    <%--    <link rel="stylesheet" href="assets/css/layout/styleAdmin.css">--%>
    <title>AdminKit Demo - Bootstrap 5 Admin Template</title>

    <link href="./assets/css/boostrap/app.css" rel="stylesheet">
    <%--    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600&display=swap" rel="stylesheet">--%>
    <style>
        <jsp:include page="SharedViews/block_error.jsp" />
    </style>
</head>
<style>
    body {
        font-family: "Arial", Helvetica, sans-serif;
        font-weight: normal;
        font-size: 16px;


    }
</style>
<body>

<div class="wrapper">
    <%--    <nav id="sidebar" class="sidebar js-sidebar">--%>
    <%--        <div class="sidebar-content js-simplebar">--%>
    <%--            <a class="sidebar-brand" href="index.html">--%>
    <%--                <span class="align-middle">AdminKit</span>--%>
    <%--            </a>--%>

    <%--            <ul class="sidebar-nav">--%>
    <%--                <li class="sidebar-header">--%>
    <%--                    Pages--%>
    <%--                </li>--%>

    <%--                <li class="sidebar-item active">--%>
    <%--                    <a class="sidebar-link" href="index.html">--%>
    <%--                        <i class="align-middle" data-feather="sliders"></i> <span class="align-middle">Dashboard</span>--%>
    <%--                    </a>--%>
    <%--                </li>--%>

    <%--                <li class="sidebar-item">--%>
    <%--                    <a class="sidebar-link" href="pages-profile.html">--%>
    <%--                        <i class="align-middle" data-feather="user"></i> <span class="align-middle">Profile</span>--%>
    <%--                    </a>--%>
    <%--                </li>--%>

    <%--                <li class="sidebar-item">--%>
    <%--                    <a class="sidebar-link" href="pages-sign-in.html">--%>
    <%--                        <i class="align-middle" data-feather="log-in"></i> <span class="align-middle">Sign In</span>--%>
    <%--                    </a>--%>
    <%--                </li>--%>

    <%--                <li class="sidebar-item">--%>
    <%--                    <a class="sidebar-link" href="pages-sign-up.html">--%>
    <%--                        <i class="align-middle" data-feather="user-plus"></i> <span class="align-middle">Sign Up</span>--%>
    <%--                    </a>--%>
    <%--                </li>--%>

    <%--                <li class="sidebar-item">--%>
    <%--                    <a class="sidebar-link" href="pages-blank.html">--%>
    <%--                        <i class="align-middle" data-feather="book"></i> <span class="align-middle">Blank</span>--%>
    <%--                    </a>--%>
    <%--                </li>--%>

    <%--                <li class="sidebar-header">--%>
    <%--                    Tools & Components--%>
    <%--                </li>--%>

    <%--                <li class="sidebar-item">--%>
    <%--                    <a class="sidebar-link" href="ui-buttons.html">--%>
    <%--                        <i class="align-middle" data-feather="square"></i> <span class="align-middle">Buttons</span>--%>
    <%--                    </a>--%>
    <%--                </li>--%>

    <%--                <li class="sidebar-item">--%>
    <%--                    <a class="sidebar-link" href="ui-forms.html">--%>
    <%--                        <i class="align-middle" data-feather="check-square"></i> <span class="align-middle">Forms</span>--%>
    <%--                    </a>--%>
    <%--                </li>--%>

    <%--                <li class="sidebar-item">--%>
    <%--                    <a class="sidebar-link" href="ui-cards.html">--%>
    <%--                        <i class="align-middle" data-feather="grid"></i> <span class="align-middle">Cards</span>--%>
    <%--                    </a>--%>
    <%--                </li>--%>

    <%--                <li class="sidebar-item">--%>
    <%--                    <a class="sidebar-link" href="ui-typography.html">--%>
    <%--                        <i class="align-middle" data-feather="align-left"></i> <span class="align-middle">Typography</span>--%>
    <%--                    </a>--%>
    <%--                </li>--%>

    <%--                <li class="sidebar-item">--%>
    <%--                    <a class="sidebar-link" href="icons-feather.html">--%>
    <%--                        <i class="align-middle" data-feather="coffee"></i> <span class="align-middle">Icons</span>--%>
    <%--                    </a>--%>
    <%--                </li>--%>

    <%--                <li class="sidebar-header">--%>
    <%--                    Plugins & Addons--%>
    <%--                </li>--%>

    <%--                <li class="sidebar-item">--%>
    <%--                    <a class="sidebar-link" href="charts-chartjs.html">--%>
    <%--                        <i class="align-middle" data-feather="bar-chart-2"></i> <span class="align-middle">Charts</span>--%>
    <%--                    </a>--%>
    <%--                </li>--%>

    <%--                <li class="sidebar-item">--%>
    <%--                    <a class="sidebar-link" href="maps-google.html">--%>
    <%--                        <i class="align-middle" data-feather="map"></i> <span class="align-middle">Maps</span>--%>
    <%--                    </a>--%>
    <%--                </li>--%>
    <%--            </ul>--%>

    <%--            <div class="sidebar-cta">--%>
    <%--                <div class="sidebar-cta-content">--%>
    <%--                    <strong class="d-inline-block mb-2">Upgrade to Pro</strong>--%>
    <%--                    <div class="mb-3 text-sm">--%>
    <%--                        Are you looking for more components? Check out our premium version.--%>
    <%--                    </div>--%>
    <%--                    <div class="d-grid">--%>
    <%--                        <a href="upgrade-to-pro.html" class="btn btn-primary">Upgrade to Pro</a>--%>
    <%--                    </div>--%>
    <%--                </div>--%>
    <%--            </div>--%>
    <%--        </div>--%>
    <%--    </nav>--%>
    <jsp:include page="SharedViews/SideBarAdmin.jsp"/>
    <div class="container" style="margin: 0 !important; width: 100%">
        <div class="main">
            <nav class="navbar navbar-expand navbar-light navbar-bg">
                <a class="sidebar-toggle js-sidebar-toggle">
                    <i class="hamburger align-self-center"></i>
                </a>

                <div class="navbar-collapse collapse">
                    <ul class="navbar-nav navbar-align">
                        <li class="nav-item dropdown">
                            <a class="nav-icon dropdown-toggle" href="#" id="alertsDropdown" data-bs-toggle="dropdown">
                                <div class="position-relative">
                                    <i class="align-middle" data-feather="bell"></i>
                                    <span class="indicator">4</span>
                                </div>
                            </a>
                            <div class="dropdown-menu dropdown-menu-lg dropdown-menu-end py-0"
                                 aria-labelledby="alertsDropdown">
                                <div class="dropdown-menu-header">
                                    4 New Notifications
                                </div>
                                <div class="list-group">
                                    <a href="#" class="list-group-item">
                                        <div class="row g-0 align-items-center">
                                            <div class="col-2">
                                                <i class="text-danger" data-feather="alert-circle"></i>
                                            </div>
                                            <div class="col-10">
                                                <div class="text-dark">Update completed</div>
                                                <div class="text-muted small mt-1">Restart server 12 to complete the
                                                    update.
                                                </div>
                                                <div class="text-muted small mt-1">30m ago</div>
                                            </div>
                                        </div>
                                    </a>
                                    <a href="#" class="list-group-item">
                                        <div class="row g-0 align-items-center">
                                            <div class="col-2">
                                                <i class="text-warning" data-feather="bell"></i>
                                            </div>
                                            <div class="col-10">
                                                <div class="text-dark">Lorem ipsum</div>
                                                <div class="text-muted small mt-1">Aliquam ex eros, imperdiet vulputate
                                                    hendrerit et.
                                                </div>
                                                <div class="text-muted small mt-1">2h ago</div>
                                            </div>
                                        </div>
                                    </a>
                                    <a href="#" class="list-group-item">
                                        <div class="row g-0 align-items-center">
                                            <div class="col-2">
                                                <i class="text-primary" data-feather="home"></i>
                                            </div>
                                            <div class="col-10">
                                                <div class="text-dark">Login from 192.186.1.8</div>
                                                <div class="text-muted small mt-1">5h ago</div>
                                            </div>
                                        </div>
                                    </a>
                                    <a href="#" class="list-group-item">
                                        <div class="row g-0 align-items-center">
                                            <div class="col-2">
                                                <i class="text-success" data-feather="user-plus"></i>
                                            </div>
                                            <div class="col-10">
                                                <div class="text-dark">New connection</div>
                                                <div class="text-muted small mt-1">Christina accepted your request.
                                                </div>
                                                <div class="text-muted small mt-1">14h ago</div>
                                            </div>
                                        </div>
                                    </a>
                                </div>
                                <div class="dropdown-menu-footer">
                                    <a href="#" class="text-muted">Show all notifications</a>
                                </div>
                            </div>
                        </li>
                        <li class="nav-item dropdown">
                            <a class="nav-icon dropdown-toggle" href="#" id="messagesDropdown"
                               data-bs-toggle="dropdown">
                                <div class="position-relative">
                                    <i class="align-middle" data-feather="message-square"></i>
                                </div>
                            </a>
                            <div class="dropdown-menu dropdown-menu-lg dropdown-menu-end py-0"
                                 aria-labelledby="messagesDropdown">
                                <div class="dropdown-menu-header">
                                    <div class="position-relative">
                                        4 New Messages
                                    </div>
                                </div>
                                <div class="list-group">
                                    <a href="#" class="list-group-item">
                                        <div class="row g-0 align-items-center">
                                            <div class="col-2">
                                                <img src="img/avatars/avatar-5.jpg"
                                                     class="avatar img-fluid rounded-circle" alt="Vanessa Tucker">
                                            </div>
                                            <div class="col-10 ps-2">
                                                <div class="text-dark">Vanessa Tucker</div>
                                                <div class="text-muted small mt-1">Nam pretium turpis et arcu. Duis arcu
                                                    tortor.
                                                </div>
                                                <div class="text-muted small mt-1">15m ago</div>
                                            </div>
                                        </div>
                                    </a>
                                    <a href="#" class="list-group-item">
                                        <div class="row g-0 align-items-center">
                                            <div class="col-2">
                                                <img src="img/avatars/avatar-2.jpg"
                                                     class="avatar img-fluid rounded-circle" alt="William Harris">
                                            </div>
                                            <div class="col-10 ps-2">
                                                <div class="text-dark">William Harris</div>
                                                <div class="text-muted small mt-1">Curabitur ligula sapien euismod
                                                    vitae.
                                                </div>
                                                <div class="text-muted small mt-1">2h ago</div>
                                            </div>
                                        </div>
                                    </a>
                                    <a href="#" class="list-group-item">
                                        <div class="row g-0 align-items-center">
                                            <div class="col-2">
                                                <img src="img/avatars/avatar-4.jpg"
                                                     class="avatar img-fluid rounded-circle" alt="Christina Mason">
                                            </div>
                                            <div class="col-10 ps-2">
                                                <div class="text-dark">Christina Mason</div>
                                                <div class="text-muted small mt-1">Pellentesque auctor neque nec urna.
                                                </div>
                                                <div class="text-muted small mt-1">4h ago</div>
                                            </div>
                                        </div>
                                    </a>
                                    <a href="#" class="list-group-item">
                                        <div class="row g-0 align-items-center">
                                            <div class="col-2">
                                                <img src="img/avatars/avatar-3.jpg"
                                                     class="avatar img-fluid rounded-circle" alt="Sharon Lessman">
                                            </div>
                                            <div class="col-10 ps-2">
                                                <div class="text-dark">Sharon Lessman</div>
                                                <div class="text-muted small mt-1">Aenean tellus metus, bibendum sed,
                                                    posuere ac, mattis non.
                                                </div>
                                                <div class="text-muted small mt-1">5h ago</div>
                                            </div>
                                        </div>
                                    </a>
                                </div>
                                <div class="dropdown-menu-footer">
                                    <a href="#" class="text-muted">Show all messages</a>
                                </div>
                            </div>
                        </li>
                        <li class="nav-item dropdown">
                            <a class="nav-icon dropdown-toggle d-inline-block d-sm-none" href="#"
                               data-bs-toggle="dropdown">
                                <i class="align-middle" data-feather="settings"></i>
                            </a>

                            <a class="nav-link dropdown-toggle d-none d-sm-inline-block" href="#"
                               data-bs-toggle="dropdown">
                                <img src="img/avatars/avatar.jpg" class="avatar img-fluid rounded me-1"
                                     alt="Charles Hall"/> <span class="text-dark">Charles Hall</span>
                            </a>
                            <div class="dropdown-menu dropdown-menu-end">
                                <a class="dropdown-item" href="pages-profile.html"><i class="align-middle me-1"
                                                                                      data-feather="user"></i>
                                    Profile</a>
                                <a class="dropdown-item" href="#"><i class="align-middle me-1"
                                                                     data-feather="pie-chart"></i> Analytics</a>
                                <div class="dropdown-divider"></div>
                                <a class="dropdown-item" href="index.html"><i class="align-middle me-1"
                                                                              data-feather="settings"></i> Settings &
                                    Privacy</a>
                                <a class="dropdown-item" href="#"><i class="align-middle me-1"
                                                                     data-feather="help-circle"></i> Help Center</a>
                                <div class="dropdown-divider"></div>
                                <a class="dropdown-item" href="#">Log out</a>
                            </div>
                        </li>
                    </ul>
                </div>
            </nav>

            <main class="content">
                <div class="container-fluid p-0">

                    <h1 class="h3 mb-3"><strong>THỐNG KÊ</strong> TỔNG QUAN </h1>

                    <div class="row">
                        <div class="row">
                            <div class="col-xxl-8 d-flex">

                            </div>

                            <div class="col-xl-4 col-xxl-4 d-flex">
                                <select id="orderFilter" class="form-select mb-3">
                                    <option value="today">Hôm nay</option>
                                    <option value="week">Tuần này</option>
                                    <option value="month">Tháng này</option>
                                    <option value="year">Năm này</option>
                                </select>
                            </div>

                        </div>
                        <div class="row">
                            <div class="col-xl-6 col-xxl-6 d-flex">
                                <div class="w-100">
                                    <div class="row">
                                        <div class="col-sm-6">
                                            <div class="card">
                                                <div class="card-body">
                                                    <div class="row">
                                                        <div class="col mt-0">
                                                            <h5 class="card-title">Người dùng mới</h5>
                                                        </div>
                                                        <div class="col-auto">
                                                            <div class="stat text-primary">
                                                                <i class="align-middle" data-feather="users"></i>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <h1 class="mt-1 mb-3" id="newUsersCount">0</h1>
                                                    <div class="mb-0">
                                                        <span id="percentChangeUsers" class="text-success-user">0%</span>
                                                        <span class="text-muted-user" >So với cùng kì</span>
                                                    </div>
                                                </div>
                                            </div>

                                            <div class="card">
                                                <div class="card-body">
                                                    <div class="row">
                                                        <div class="col mt-0">
                                                            <h5 class="card-title">Người</h5>
                                                        </div>

                                                        <div class="col-auto">
                                                            <div class="stat text-primary">
                                                                <i class="align-middle" data-feather="users"></i>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <h1 class="mt-1 mb-3">14.212</h1>
                                                    <div class="mb-0">
                                                        <span class="text-success">5.25%</span>
                                                        <span class="text-muted">So với cùng kì</span>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-sm-6">
                                            <div class="card">
                                                <div class="card-body">
                                                    <div class="row">
                                                        <div class="col mt-0">
                                                            <h5 class="card-title">Tổng doanh thu</h5>
                                                        </div>

                                                        <div class="col-auto">
                                                            <div class="stat text-primary">
                                                                <i class="align-middle" data-feather="dollar-sign"></i>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <h1 class="mt-1 mb-3" id="totalRevenue">0đ</h1>
                                                    <div class="mb-0">
                                                        <span class="text-success-total" id="percentChangeRevenue">0%</span>
                                                        <span class="text-muted-toltal">So với cùng kì</span>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="card">
                                                <div class="card-body">
                                                    <div class="row">
                                                        <div class="col mt-0">
                                                            <h5 class="card-title mb-1">Tổng đơn hàng</h5>
                                                        </div>

                                                        <div class="col-auto d-flex align-items-start gap-2">
                                                            <div class="stat text-primary">
                                                                <i class="align-middle" data-feather="shopping-cart"></i>
                                                            </div>

                                                            <div class="info-icon position-relative">
                                                                <i class="align-middle text-muted" data-feather="info" style="cursor: pointer;"></i>

                                                                <div class="custom-tooltip">
                                                                    <div class="fw-bold mb-2">📋 Chi tiết đơn hàng</div>
                                                                    <div class="d-flex justify-content-between align-items-center mb-1">
                                                                        <span>🟡 Đang xử lý</span> <span class="badge bg-warning text-dark" id="processingCount">0</span>
                                                                    </div>
                                                                    <div class="d-flex justify-content-between align-items-center mb-1">
                                                                        <span>🚚 Đang vận chuyển</span> <span class="badge bg-info text-dark" id="shippingCount">0</span>
                                                                    </div>
                                                                    <div class="d-flex justify-content-between align-items-center mb-1">
                                                                        <span>✅ Hoàn thành</span> <span class="badge bg-success" id="completedCount">0</span>
                                                                    </div>
                                                                    <div class="d-flex justify-content-between align-items-center">
                                                                        <span>❌ Đã hủy</span> <span class="badge bg-danger" id="cancelledCount">0</span>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <h1 class="mt-1 mb-3" id="totalOrdersCount">0</h1>

                                                    <div class="mb-0">
                                                        <span class="text-success-order" id="percentChangeOrder">+0%</span>
                                                        <span class="text-muted-order">So với cùng kỳ</span>
                                                    </div>


                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                    </div>
                    <div class="row">

                        <div class="row">
                            <div class="col-xxl-8 d-flex">

                            </div>

                            <div class="col-xl-4 col-xxl-4 d-flex">
                                <select class="form-select mb-3" id="filterSelect">
                                    <option value="week">Tuần này</option>
                                    <option value="month">Tháng này</option>
                                    <option value="year">Năm nay</option>
                                </select>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-xl-8 col-xxl-8">
                                <div class="card flex-fill w-100">
                                    <div class="card-header">

                                        <h5 class="card-title mb-0" style="font-weight: bold; color: black;" >Doanh thu </h5>
                                    </div>
                                    <div class="card-body py-3">
                                        <div class="chart chart-sm">
                                            <canvas id="chartjs-dashboard-line" style="height: 350px !important;"></canvas>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="col-4 col-lg-4 col-xxl-4 d-flex">
                                <div class="card flex-fill">
                                    <div class="card-header">
                                        <select id="filterProductSelect" class="form-select mb-3" style="font-weight: bold; color: black;">
                                            <option value="top-seller">Sản phẩm bán chạy</option>
                                            <option value="non-seller">Sản phẩm không bán chạy</option>
                                        </select>
                                    </div>
                                    <div style="max-height: 400px; overflow-y: auto;">
                                        <table class="table table-hover my-0" style="font-size: 14px">
                                        <thead>
                                        <tr>
                                            <th style="width: 70%">Tên sản phẩm</th>
                                            <th class="d-none d-md-table-cell text-md-center">Đã bán</th>
                                        </tr>
                                        </thead>
                                        <tbody id="bestSellingProducts">
                                        </tbody>
                                    </table>
                                    <script>
                                        function loadProducts() {
                                            var filter = document.getElementById('filterSelect').value;
                                            var productType = document.getElementById('filterProductSelect').value;

                                            let url = '/top-products?productType=' + productType;

                                            if (productType === 'top-seller') {
                                                url += '&filter=' + filter;
                                            }

                                            fetch(url)
                                                .then(response => response.json())
                                                .then(data => {
                                                    console.log('Fetched data:', data);

                                                    var tableBody = document.getElementById('bestSellingProducts');
                                                    tableBody.innerHTML = '';

                                                    if (data && Array.isArray(data) && data.length > 0) {
                                                        data.forEach(item => {
                                                            var row = document.createElement('tr');

                                                            var cell1 = document.createElement('td');
                                                            cell1.textContent = item.name;

                                                            var cell2 = document.createElement('td');
                                                            cell2.textContent = item.totalSold;
                                                            cell2.classList.add('text-center');

                                                            row.appendChild(cell1);
                                                            row.appendChild(cell2);

                                                            tableBody.appendChild(row);
                                                        });
                                                    } else {
                                                        tableBody.innerHTML = '<tr><td colspan="2" class="text-center">Không có sản phẩm nào</td></tr>';
                                                    }
                                                })
                                                .catch(error => {
                                                    console.error('Error fetching data:', error);
                                                    var tableBody = document.getElementById('bestSellingProducts');
                                                    tableBody.innerHTML = '<tr><td colspan="2" class="text-center text-danger">Không thể tải dữ liệu</td></tr>';
                                                });
                                        }

                                        document.getElementById('filterSelect').addEventListener('change', function() {
                                            loadProducts();
                                        });

                                        document.getElementById('filterProductSelect').addEventListener('change', function() {
                                            var productType = this.value;
                                            var filterSelect = document.getElementById('filterSelect');

                                            if (productType === 'non-seller') {
                                                filterSelect.disabled = true;
                                            } else {
                                                filterSelect.disabled = false;
                                            }

                                            loadProducts();
                                        });

                                        document.addEventListener('DOMContentLoaded', function() {
                                            loadProducts();
                                        });
                                    </script>
                                </div>
                            </div>
                        </div>

                        </div>


                    </div>


                </div>
            </main>


        </div>
    </div>
</div>

<script src="./assets/js/app.js"></script>

<script>
    document.addEventListener("DOMContentLoaded", function () {
        var ctx = document.getElementById("chartjs-dashboard-line").getContext("2d");
        var gradient = ctx.createLinearGradient(0, 0, 0, 225);
        gradient.addColorStop(0, "rgba(215, 227, 244, 1)");
        gradient.addColorStop(1, "rgba(215, 227, 244, 0)");

        fetch('/revenue')
            .then(response => response.json())
            .then(data => {
                new Chart(ctx, {
                    type: "line",
                    data: {
                        labels: ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"],
                        datasets: [{
                            label: "Doanh thu ($)",
                            fill: true,
                            backgroundColor: gradient,
                            borderColor: window.theme.primary || "#4e73df",
                            data: data,
                            borderWidth: 2,
                            tension: 0.4
                        }]
                    },
                    options: {
                        maintainAspectRatio: false,
                        responsive: true,
                        legend: { display: false },
                        tooltips: { intersect: false },
                        scales: {
                            x: { reverse: false, grid: { display: false } },
                            y: {
                                ticks: {
                                    stepSize: 500,
                                    beginAtZero: true,
                                    callback: function(value) { return '$' + value.toLocaleString(); }
                                },
                                grid: { color: "rgba(0,0,0,0.1)" }
                            }
                        }
                    }
                });
            })
            .catch(error => console.error('Error fetching revenue data:', error));
    });
</script>
<script>
    document.addEventListener("DOMContentLoaded", function () {
        // Pie chart
        new Chart(document.getElementById("chartjs-dashboard-pie"), {
            type: "pie",
            data: {
                labels: ["Chrome", "Firefox", "IE"],
                datasets: [{
                    data: [4306, 3801, 1689],
                    backgroundColor: [
                        window.theme.primary,
                        window.theme.warning,
                        window.theme.danger
                    ],
                    borderWidth: 5
                }]
            },
            options: {
                responsive: !window.MSInputMethodContext,
                maintainAspectRatio: false,
                legend: {
                    display: false
                },
                cutoutPercentage: 75
            }
        });
    });
</script>
<script>
    document.addEventListener("DOMContentLoaded", function () {
        // Bar chart
        new Chart(document.getElementById("chartjs-dashboard-bar"), {
            type: "bar",
            data: {
                labels: ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"],
                datasets: [{
                    label: "This year",
                    backgroundColor: window.theme.primary,
                    borderColor: window.theme.primary,
                    hoverBackgroundColor: window.theme.primary,
                    hoverBorderColor: window.theme.primary,
                    data: [54, 67, 41, 55, 62, 45, 55, 73, 60, 76, 48, 79],
                    barPercentage: .75,
                    categoryPercentage: .5
                }]
            },
            options: {
                maintainAspectRatio: false,
                legend: {
                    display: false
                },
                scales: {
                    yAxes: [{
                        gridLines: {
                            display: false
                        },
                        stacked: false,
                        ticks: {
                            stepSize: 20
                        }
                    }],
                    xAxes: [{
                        stacked: false,
                        gridLines: {
                            color: "transparent"
                        }
                    }]
                }
            }
        });
    });
</script>
<script>
    document.addEventListener("DOMContentLoaded", function () {
        var markers = [{
            coords: [31.230391, 121.473701],
            name: "Shanghai"
        },
            {
                coords: [28.704060, 77.102493],
                name: "Delhi"
            },
            {
                coords: [6.524379, 3.379206],
                name: "Lagos"
            },
            {
                coords: [35.689487, 139.691711],
                name: "Tokyo"
            },
            {
                coords: [23.129110, 113.264381],
                name: "Guangzhou"
            },
            {
                coords: [40.7127837, -74.0059413],
                name: "New York"
            },
            {
                coords: [34.052235, -118.243683],
                name: "Los Angeles"
            },
            {
                coords: [41.878113, -87.629799],
                name: "Chicago"
            },
            {
                coords: [51.507351, -0.127758],
                name: "London"
            },
            {
                coords: [40.416775, -3.703790],
                name: "Madrid "
            }
        ];
        var map = new jsVectorMap({
            map: "world",
            selector: "#world_map",
            zoomButtons: true,
            markers: markers,
            markerStyle: {
                initial: {
                    r: 9,
                    strokeWidth: 7,
                    stokeOpacity: .4,
                    fill: window.theme.primary
                },
                hover: {
                    fill: window.theme.primary,
                    stroke: window.theme.primary
                }
            },
            zoomOnScroll: false
        });
        window.addEventListener("resize", () => {
            map.updateSize();
        });
    });
</script>
<script>
    document.addEventListener("DOMContentLoaded", function () {
        var date = new Date(Date.now() - 5 * 24 * 60 * 60 * 1000);
        var defaultDate = date.getUTCFullYear() + "-" + (date.getUTCMonth() + 1) + "-" + date.getUTCDate();
        document.getElementById("datetimepicker-dashboard").flatpickr({
            inline: true,
            prevArrow: "<span title=\"Previous month\">&laquo;</span>",
            nextArrow: "<span title=\"Next month\">&raquo;</span>",
            defaultDate: defaultDate
        });
    });
</script>
<script>
    document.addEventListener('DOMContentLoaded', function () {
        const selectFilter = document.querySelector('#orderFilter');
        const totalOrderElement = document.querySelector('#totalOrdersCount');
        const totalRevenueElement = document.querySelector('#totalRevenue');
        const cardTitle = document.querySelector('.card-title');
        const changeRateElement = document.querySelector('#percentChangeOrder');
        const changeRateElementRevenue = document.querySelector('#percentChangeRevenue');
        const changeRateElementUser = document.querySelector('#percentChangeUsers');
        const comparisonTextElement_1 = document.querySelector('.text-muted-order');
        const comparisonTextElement_2 = document.querySelector('.text-muted-toltal');
        const comparisonTextElement_3 = document.querySelector('.text-muted-user');
        const newUsersCountElement = document.querySelector('#newUsersCount');

        selectFilter.addEventListener('change', function () {
            const selectedFilter = this.value;
            if (!["today", "week", "month", "year"].includes(selectedFilter)) {
                console.warn("Invalid filter selected.");
                return;
            }
            fetchOrderData(selectedFilter);
        });

        function fetchOrderData(selectedFilter) {
            const orderUrl = "/order-status-summary?filter=" + selectedFilter;
            const revenueUrl = "/revenueOrder?filter=" + selectedFilter;
            const userUrl = "/newUsersStats?filter=" + selectedFilter;

            Promise.all([
                fetch(orderUrl).then(response => response.json()),
                fetch(userUrl).then(response => response.json()),
                fetch(revenueUrl).then(response => response.json())
            ])
                .then(([orderData, userData, revenueData]) => {
                    const totalOrders = orderData.current.reduce((acc, item) => acc + item.count, 0);
                    const percentChangeOrder = parseFloat(orderData.percentChange);

                    const totalRevenue = revenueData.revenue;
                    const percentChangeRevenue = parseFloat(revenueData.percentChangeRevenue);

                    const newUsers = userData.newUsers;
                    const percentChangeUsers = userData.percentChangeUsers;

                    updateUI(orderData, totalOrders, percentChangeOrder, totalRevenue, percentChangeRevenue, newUsers, percentChangeUsers, selectedFilter);
                })
                .catch(err => console.error("Error fetching order data:", err));
        }

        function updateUI(orderData, totalOrders, percentChangeOrder, totalRevenue, percentChangeRevenue, newUsers, percentChangeUsers, selectedFilter) {
            if (totalOrderElement) {
                totalOrderElement.textContent = totalOrders;
            }

            if (totalRevenueElement) {
                const formattedRevenue = parseFloat(totalRevenue).toLocaleString("vi-VN", {
                    style: "currency",
                    currency: "VND"
                });
                totalRevenueElement.textContent = formattedRevenue;
            }

            let percentTextOrder = '0%';
            if (typeof percentChangeOrder === 'number' && !isNaN(percentChangeOrder)) {
                const formattedOrder = Math.abs(percentChangeOrder).toFixed(2);
                if (percentChangeOrder > 0) {
                    changeRateElement.classList.remove('text-danger');
                    changeRateElement.classList.add('text-success');
                    percentTextOrder = `+` + formattedOrder + `%`;
                } else if (percentChangeOrder < 0) {
                    changeRateElement.classList.remove('text-success');
                    changeRateElement.classList.add('text-danger');
                    percentTextOrder = `-` + formattedOrder + `%`;
                } else {
                    changeRateElement.classList.remove('text-success', 'text-danger');
                }
            }

            if (changeRateElement) {
                changeRateElement.textContent = percentTextOrder;
            }

            let percentTextRevenue = '0%';
            if (typeof percentChangeRevenue === 'number' && !isNaN(percentChangeRevenue)) {
                const formattedRevenue = Math.abs(percentChangeRevenue).toFixed(2);
                if (percentChangeRevenue > 0) {
                    changeRateElementRevenue.classList.remove('text-danger');
                    changeRateElementRevenue.classList.add('text-success');
                    percentTextRevenue = `+` + formattedRevenue + `%`;
                } else if (percentChangeRevenue < 0) {
                    changeRateElementRevenue.classList.remove('text-success');
                    changeRateElementRevenue.classList.add('text-danger');
                    percentTextRevenue = `-` + formattedRevenue + `%`;
                } else {
                    changeRateElementRevenue.classList.remove('text-success', 'text-danger');
                }
            }

            if (changeRateElementRevenue) {
                changeRateElementRevenue.textContent = percentTextRevenue;
            }

            // Update new users data
            if (newUsersCountElement) {
                newUsersCountElement.textContent = newUsers;
            }

            let percentTextUsers = '0%';
            if (typeof percentChangeUsers === 'number' && !isNaN(percentChangeUsers)) {
                const formattedUsers = Math.abs(percentChangeUsers).toFixed(2);
                if (percentChangeUsers > 0) {
                    changeRateElementUser.classList.remove('text-danger');
                    changeRateElementUser.classList.add('text-success');
                    percentTextUsers = `+` + formattedUsers + `%`;
                } else if (percentChangeUsers < 0) {
                    changeRateElementUser.classList.remove('text-success');
                    changeRateElementUser.classList.add('text-danger');
                    percentTextUsers = `-` + formattedUsers + `%`;
                } else {
                    changeRateElementUser.classList.remove('text-success', 'text-danger');
                }
            }

            if (changeRateElementUser) {
                changeRateElementUser.textContent = percentTextUsers;
            }

            const statusIds = {
                "processingCount": 0,
                "shippingCount": 0,
                "completedCount": 0,
                "cancelledCount": 0
            };
            for (const id in statusIds) {
                const el = document.getElementById(id);
                if (el) el.textContent = 0;
            }

            const statusMap = {
                "Đang xử lí": "processingCount",
                "Đang vận chuyển": "shippingCount",
                "Hoàn thành": "completedCount",
                "Đã hủy": "cancelledCount"
            };

            orderData.current.forEach(item => {
                const elementId = statusMap[item.statusName];
                if (elementId) {
                    const el = document.getElementById(elementId);
                    if (el) el.textContent = item.count;
                }
            });

            if (comparisonTextElement_1 && comparisonTextElement_2 && comparisonTextElement_2) {
                let textCompare = "So với cùng kỳ";
                switch (selectedFilter) {
                    case 'today':
                        textCompare = 'So với hôm qua';
                        break;
                    case 'week':
                        textCompare = 'So với tuần trước';
                        break;
                    case 'month':
                        textCompare = 'So với tháng trước';
                        break;
                    case 'year':
                        textCompare = 'So với năm trước';
                        break;
                }
                comparisonTextElement_1.textContent = textCompare;
                comparisonTextElement_2.textContent = textCompare;
                comparisonTextElement_3.textContent = textCompare;
            }
        }
    });

</script>

</body>

</html>