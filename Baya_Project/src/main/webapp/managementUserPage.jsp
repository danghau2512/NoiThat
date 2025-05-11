<%--
  Created by IntelliJ IDEA.
  User: PHAMTAI
  Date: 4/12/2025
  Time: 5:27 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Title</title>
</head>
<body>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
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
    <link href="https://cdn.lineicons.com/4.0/lineicons.css" rel="stylesheet"/>
    <link rel="canonical" href="https://demo-basic.adminkit.io/"/>
    <%--    <link rel="stylesheet" href="assets/css/layout/styleAdmin.css">--%>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/Ladda/1.0.6/ladda-themeless.min.css"/>
    <title>AdminKit Demo - Bootstrap 5 Admin Template</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css">
    <link href="./assets/css/boostrap/app.css" rel="stylesheet">
    <link href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" rel="stylesheet">
    <!-- DataTables CSS -->
    <link rel="stylesheet" href="https://cdn.datatables.net/1.13.6/css/jquery.dataTables.min.css">
    <link href="https://cdn.jsdelivr.net/npm/flowbite@3.1.2/dist/flowbite.min.css" rel="stylesheet"/>
    <script src="https://cdn.jsdelivr.net/npm/flowbite@3.1.2/dist/flowbite.min.js"></script>
    <!-- Thêm SweetAlert2 CSS -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/sweetalert2@11.7.6/dist/sweetalert2.min.css">
    <!-- Thêm SweetAlert2 JS -->
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/@tarekraafat/autocomplete.js@10.2.9/dist/css/autoComplete.min.css">

    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11.7.6/dist/sweetalert2.min.js"></script>
    <%--    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600&display=swap" rel="stylesheet">--%>
</head>
<style>
    body {
        font-family: "Arial", Helvetica, sans-serif;
        font-weight: normal;
        font-size: 16px;

    }

    .input_recom-wrap {

        position: relative;
        flex: 1;
        width: 415px;
        margin: 0 25px;

    }

    .search_recom {

        z-index: 1000;
        top: 100%;
        left: 0;
        width: 100%;
        height: fit-content;
        position: absolute;
        background-color: #246fdf;
        display: block;
    }
    .autoComplete_highlighted {
        all: unset;
    }

    .header_search:focus-within .search_recom {
        display: block;
    }

    .recom_item {
        padding: 15px 20px;
        display: flex;

        height: 20%;
        background-color: #fff;
        color: #0e2238;

    }

    .recom_item p {
        color: #0e2238 !important;
    }

    .header_search {
        width: 100% !important;
        height: 100% !important;
        margin-left: 0 !important;
        margin-right: 0 !important;
    }

    .recom_item:hover {
        cursor: pointer;
        background-color: rgb(239, 239, 239);
        color: var(--main_bg);
    }


    .modal {
        align-items: center;
        justify-content: center;
    }

    .modal-dialog {
        max-width: 800px;
    }

    .modal-content {
        border-radius: 12px;
        padding: 20px;
    }

    .modal-header {
        text-align: center;
        border-bottom: none;
    }

    .modal-title {
        font-size: 20px;
        text-align: center;
        font-weight: bold;
        color: rgba(0, 0, 0, 0.88);
        width: 100%;
    }

    .mb-3 {
        margin-bottom: 15px;
    }

    .form-label {
        font-weight: 600;
        color: #616161;
        display: block;
    }

    .form-control {
        border-radius: 8px;
        padding: 10px;
        font-size: 14px;
        border: 1px solid #ccc;
    }

    .form-control:focus {
        border-color: #007bff;
        box-shadow: 0 0 5px rgba(0, 123, 255, 0.3);
    }

    .btn-primary {
        background-color: #007bff;
        border-radius: 8px;
        padding: 10px;
        font-size: 16px;
        text-align: center;
        width: 100%;
    }

    .btn-close {
        position: absolute;
        right: 35px;
        top: 30px;
    }

    .small-popup {
        width: 320px !important;
        font-size: 14px !important;
        padding: 15px !important;
    }

    .rmh {
        margin-left: 10px;
        padding: 0;
        width: 100%;
    }

    .checkbox-container {
        display: flex;
        flex-wrap: wrap;

    }

    .checkbox-container label {
        width: 50%;
        box-sizing: border-box;
        padding: 4px 0;
    }

    .d-flex .btn-print {
        margin-top: -55px;
        display: flex;
        height: 33px;
        width: 60px;
        gap: 6px;
        align-items: center;
        justify-content: center;
        margin-left: 10px;
    }


</style>
<body>

<div class="wrapper">

    <jsp:include page="/SharedViews/SideBarAdmin.jsp"/>
    <div class="container  users-container" style="margin: 0 !important; width: 100%">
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

                    <h1 class="h3 mb-3"><strong>QUẢN LÍ THÀNH VIÊN</strong> QUẢN TRỊ</h1>
                    <div class="row">
                        <div class="col-lg-2 mb-2">


                            <button class="btn mb-1 btn-outline-info new-UserExist"><i class="fa-solid fa-plus"></i>
                                Chưa tồn tại
                            </button>
                        </div>
                        <div class="col-lg-8 mb-2"></div>

                        <div class="col-lg-2 mb-2" style="padding-left:40px;   right: 0">


                            <button class="btn mb-1 btn-outline-info btn_newNotExist" style="justify-content: right"><i
                                    class="fa-solid fa-plus"></i> Đã tồn tại
                            </button>
                        </div>

                    </div>
                    <div class="row">
                        <div class="col-12 col-lg-12 col-xxl-12 d-flex">
                            <div class="card flex-fill">
                                <div class="card-header">

                                    <h5 class="card-title mb-0">Sản phẩm bán chạy</h5>
                                </div>
                                <table class="table table-hover my-0" style="font-size: 14px">
                                    <thead>
                                    <tr>
                                        <th style="width: 10%">STT</th>
                                        <th class="d-none d-md-table-cell">Tên tài khoản</th>
                                        <th class="d-none d-md-table-cell">Email</th>
                                        <th class="d-none d-md-table-cell">Các chức năng</th>
                                        <th style="width: 5%">Sửa</th>
                                        <th style="width: 5%">Xóa</th>


                                    </tr>
                                    </thead>
                                    <tbody>

                                    <tr>


                                        <td class="d-none d-md-table-cell ">20</td>
                                        <td class="d-none d-md-table-cell ">Tai 2k8</td>
                                        <td class="d-none d-md-table-cell ">duck@gmail.com</td>
                                        <td class="d-none d-md-table-cell ">
                                            <div class="btn btn-outline-danger">Info</div>
                                        </td>
                                        <%--                                        $(".btn-edit").click(function () {--%>
                                        <td class="d-none d-md-table-cell ">
                                            <button class="btn btn-outline-warning " id="btn-edit" data-toggle="modal">
                                                <i
                                                        class="fa-solid fa-pen-to-square"></i></button>
                                        </td>
                                        <td class="d-none d-md-table-cell ">
                                            <button class="btn btn-outline-danger" id="btn-delete"><i
                                                    class="fa-solid fa-trash"
                                                    aria-hidden="true"></i></button>
                                        </td>
                                    </tr>

                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>


                </div>
            </main>


        </div>
    </div>
</div>

<script src="./assets/js/app.js"></script>

<script src="assets/js/scriptAdmin.js"></script>

<div class="modal fade" id="newUserExist" tabindex="-1" aria-labelledby="openModalLabel" aria-hidden="true">
    <div class="modal-dialog">

        <div class="modal-content">
            <h5 class="modal-title">Thêm mới người quản trị</h5>


            <div class="card-body">

                <p style="margin-bottom: 10px; padding: 0">Họ và tên:</p>

                <div class="row">
                    <div class="col-sm-12">
                        <div class="form-group">
                            <!-- <label for="name">Name</label> --> <input class="form-control" type="text"
                                                                           placeholder="Họ và tên"></div>
                    </div>
                </div>
                <p style="margin-bottom: 10px; padding: 0">Email:</p>
                <div class="row">
                    <div class="col-sm-12">
                        <div class="form-group">
                            <div class="input-group"><input class="form-control" type="password" placeholder="Email">
                            </div>
                        </div>
                    </div>
                </div>
                <p style="margin-bottom: 10px; padding: 0">Số điện thoại:</p>
                <div class="row">
                    <div class="col-sm-12">
                        <div class="form-group">
                            <div class="input-group"><input class="form-control" type="number" placeholder="SDT"></div>
                        </div>
                    </div>
                </div>
                <p style="margin-bottom: 10px; padding: 0; font-weight: bold">Chọn vai trò</p>
                <div class="checkbox-container " style="padding-left: 20px;padding-right: 20px">
                    <label><input type="checkbox" class="form-check-input mr-2" name="option1">
                        <p class="rmh">Option 1</p></label>
                    <label><input type="checkbox" class="form-check-input mr-2" name="option1"> Option 1</label>


                </div>

            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Hủy</button>
                <button type="button" class="btn btn-danger" id="confirm">Đồng ý</button>
            </div>

        </div>

    </div>
</div>
<div class="modal fade" id="newUserNotExist" tabindex="-1" aria-labelledby="openModalLabel" aria-hidden="true">
    <div class="modal-dialog">

        <div class="modal-content  d-block">
            <h5 class="modal-title">Thêm mới người quản trị</h5>


            <div class="card-body d-block justify-content-center">

                <%--                <form class="flex items-center mx-auto w-full">--%>

                <%--                    <div class="relative w-full">--%>
                <%--                        <div class="absolute inset-y-0 start-0 flex items-center ps-3 pointer-events-none">--%>
                <%--                            <svg class="w-4 h-4 text-gray-500 dark:text-gray-400" aria-hidden="true"--%>
                <%--                                 xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 18 20">--%>
                <%--                                <path stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"--%>
                <%--                                      stroke-width="2"--%>
                <%--                                      d="M3 5v10M3 5a2 2 0 1 0 0-4 2 2 0 0 0 0 4Zm0 10a2 2 0 1 0 0 4 2 2 0 0 0 0-4Zm12 0a2 2 0 1 0 0 4 2 2 0 0 0 0-4Zm0 0V6a3 3 0 0 0-3-3H9m1.5-2-2 2 2 2"/>--%>
                <%--                            </svg>--%>
                <%--                        </div>--%>
                <%--                        <input type="text" id="simple-search"--%>
                <%--                               class="bg-gray-50 border border-gray-300 text-gray-900 text-base rounded-lg focus:ring-blue-500 focus:border-blue-500 block w-full ps-10 p-2.5  dark:bg-gray-700 dark:border-gray-600 dark:placeholder-gray-400 dark:text-white dark:focus:ring-blue-500 dark:focus:border-blue-500"--%>
                <%--                               placeholder="Tìm kiếm..." required/>--%>
                <%--                    </div>--%>
                <%--                    <button type="submit"--%>
                <%--                            class="p-2.5 ms-2 text-base font-medium text-white bg-blue-700 rounded-lg border border-blue-700 hover:bg-blue-800 focus:ring-4 focus:outline-none focus:ring-blue-300 dark:bg-blue-600 dark:hover:bg-blue-700 dark:focus:ring-blue-800">--%>
                <%--                        <svg class="w-6 h-6" aria-hidden="true" xmlns="http://www.w3.org/2000/svg" fill="none"--%>
                <%--                             viewBox="0 0 20 20">--%>
                <%--                            <path stroke="currentColor" stroke-linecap="round" stroke-linejoin="round" stroke-width="2"--%>
                <%--                                  d="m19 19-4-4m0-7A7 7 0 1 1 1 8a7 7 0 0 1 14 0Z"/>--%>
                <%--                        </svg>--%>
                <%--                        <span class="sr-only">Search</span>--%>
                <%--                    </button>--%>
                <%--                    <input id="searchInput" style="width: 100% !important;">--%>
                <%--                </form>--%>
                <%--                <input id="searchInput">--%>
                <input id="searchInput" style="width: 600px !important; " class="autoComplete_highlighted ">

                <div class="relative overflow-x-auto " style="margin: 30px 0">
                    <table class="w-full text-sm text-left rtl:text-right text-gray-500 dark:text-gray-400">
                        <thead class="text-base text-gray-700 uppercase bg-gray-50 dark:bg-gray-700 dark:text-gray-400">
                        <tr>
                            <th scope="col" class="px-2 py-2">
                                ID
                            </th>
                            <th scope="col" class="px-2 py-2">
                                Họ và tên
                            </th>
                            <th scope="col" class="px-2 py-2">
                                Email
                            </th>
                            <th scope="col" class="px-2 py-2">
                                Số điện thoại
                            </th>
                        </tr>
                        </thead>
                        <tbody>
                        <tr class="bg-white border-b dark:bg-gray-800 dark:border-gray-700 border-gray-200">
                            <th scope="row"
                                class=" text-base px-2 py-2 font-medium text-gray-900 whitespace-nowrap dark:text-white">
                                1
                            </th>
                            <td class=" text-base px-2 py-2">
                                Tài 2k8
                            </td>
                            <td class="text-base px-2 py-2">
                                em@gmail.com
                            </td>
                            <td class="text-base px-2 py-2">
                                08667899111
                            </td>
                        </tr>


                        </tbody>
                    </table>
                </div>


                <p style="margin-bottom: 10px; padding: 0; font-weight: bold">Chọn vai trò</p>
                <div class="checkbox-container " style="padding-left: 20px;padding-right: 20px">
                    <label><input type="checkbox" class="form-check-input mr-2" name="option1">
                        <p class="rmh">Option 1</p></label>
                    <label><input type="checkbox" class="form-check-input mr-2" name="option1"> Option 1</label>


                </div>

            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Hủy</button>
                <button type="button" class="btn btn-danger" id="confirm-open">Đồng ý</button>
            </div>

        </div>

    </div>
</div>
</div>
<link rel="stylesheet" href="https://code.jquery.com/ui/1.13.2/themes/base/jquery-ui.css">
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script src="https://code.jquery.com/ui/1.13.2/jquery-ui.min.js"></script>

<script>

    document.getElementById("searchInput").addEventListener("input", function () {

        console.log('da chay vao function')
        let query = this.value.trim();
        console.log(query)
        fetch("/searchByEmail?keyword=" + query, {
            method: 'GET',
            headers: {'Content-Type': 'application/x-www-form-urlencoded'},
        })
            .then(function (response) {
                return response.json();
            })
            .then(function (data) {
                // console.log('chay vao trong fetch');
                // console.log(data);
                // var result = "";
                // for (var i = 0; i < data.list.length; i++) {
                //     var item = data.list[i];
                //     console.log('hien thi item ' + item);
                //     var html = '<a class="recom_item" href="/search?keySearch=' + item + '&o=0&f=10&pi=0">' +
                //         '<p>' + item + '</p>' +
                //         '</a>';
                //     console.log(html);
                //     result += html;
                // }
                // document.getElementById('search_recom').innerHTML = result;

                console.log("data:", data);
            })
            .catch(function (error) {
                console.error('Lỗi:', error);
                alert('Đã xảy ra lỗi, vui lòng thử lại.');
            });
    })
</script>

<script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/spin.js/2.3.2/spin.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/Ladda/1.0.6/ladda.min.js"></script>
<script src="./assets/js/app.js"></script>
<div class="loader"></div>
<script src="assets/js/scriptAdmin.js"></script>
<div class="modal fade" id="openModal" tabindex="-1" aria-labelledby="openModalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="openModalLabel">Xác nhận xóa người dùng</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                Bạn có chắc chắn xóa người dùng này?
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Hủy</button>
                <button type="button" class="btn btn-danger" id="confirm-open">Đồng ý</button>
            </div>
        </div>
    </div>
</div>
<script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
<script>
    $(document).ready(function () {
        $("#btn-edit").click(function () {

            $("#editUserModal").modal("show");
        });
    });
    $(document).ready(function () {
        $("#btn-delete").click(function () {

            $("#openModal").modal("show");
        });
    });

</script>
<script>
    $(document).ready(function () {
        $(".new-UserExist").click(function () {
            console.log("da chay vao")

            $("#newUserExist").modal("show");
        });
    });
    $(document).ready(function () {
        $(".btn_newNotExist").click(function () {
            console.log("da chay vao")

            $("#newUserNotExist").modal("show");
        });
    });
</script>
<script src="https://cdn.jsdelivr.net/npm/@tarekraafat/autocomplete.js@10.2.9/dist/autoComplete.min.js"></script>
<script>
    const data = ["Apple", "Banana", "Cherry", "Date", "Elderberry", "Fig", "Grape", "Honeydew"];

    const autoCompleteJS = new autoComplete({
        selector: "#searchInput",
        placeHolder: "Tìm kiếm trái cây...",
        data: {
            src: data,
            cache: true,
        },
        resultItem: {
            highlight: true
        },
        resultsList: {
            // maxResults: 5,
            noResults: true,
            element: (list, data) => {
                if (!data.results.length) {
                    const message = document.createElement("div");
                    message.setAttribute("class", "no_result");
                    message.innerHTML = `<span>Không tìm thấy kết quả</span>`;
                    list.appendChild(message);
                }
            }
        },
        events: {
            input: {
                selection(event) {
                    const selection = event.detail.selection.value;
                    document.querySelector("#searchInput").value = selection;
                }
            }
        }
    });



</script>

<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
</body>

</html>

</body>
</html>
