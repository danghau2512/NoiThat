<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Quản lí quyền</title>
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
    <!-- Thêm SweetAlert2 CSS -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/sweetalert2@11.7.6/dist/sweetalert2.min.css">
    <!-- Thêm SweetAlert2 JS -->
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11.7.6/dist/sweetalert2.min.js"></script>

    <%--    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600&display=swap" rel="stylesheet">--%>
</head>
<style>


    body {
        font-family: "Arial", Helvetica, sans-serif;
        font-weight: normal;
        font-size: 16px;

    }

    .modal {
        align-items: center;
        justify-content: center;
    }

    .modal-dialog {
        max-width: 1200px;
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

                    <h1 class="h3 mb-3"><strong>QUẢN LÍ NHÓM TÀI NGUYÊN</strong></h1>
                    <div class="row">
                        <div class="col-lg-2 mb-2">

                            <button class="btn mb-1 btn-outline-info btn_new"><i class="fa-solid fa-plus"></i> Thêm mới
                            </button>
                        </div>

                    </div>
                    <div class="row">
                        <div class="col-12 col-lg-12 col-xxl-12 d-flex">
                            <div class="card flex-fill">

                                <table class="table table-bordered table-striped dataTable no-footer"
                                       style="font-size: 14px" id="myTable">
                                    <thead class="table-dark">
                                    <tr>
                                        <th style="width: 10%">STT</th>
                                        <th class="d-none d-md-table-cell">Tên quyền</th>

                                        <th style="width: 5%">Sửa</th>
                                        <th style="width: 5%">Xóa</th>


                                    </tr>
                                    </thead>
                                    <tbody>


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


<div class="modal fade" id="editModal" tabindex="-1" aria-labelledby="openModalLabel" aria-hidden="true">
    <div class="modal-dialog">

        <div class="modal-content">
            <h5 class="modal-title">Chỉnh sửa thông tin quyền quản trị</h5>
            <div class="form-group row pt-2 pb-2 ">
                <label class="col-sm-2 col-form-label fw-semibold">Tên quyền: </label>
                <div class="col-sm-5">
                    <input type="text" class="form-control" id="inputRoleName">
                    <input type="hidden" class="form-control" id="inputRoleID">
                </div>

                <div class="block_resource" id="edit_resource">

                </div>

            </div>


            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Hủy</button>
                <button type="button" class="btn btn-danger btn_confirm-edit">Đồng ý</button>
            </div>
        </div>
    </div>
</div>
<div class="modal fade " id="newModal" tabindex="-1" aria-labelledby="openModalLabel" aria-hidden="true">
    <div class="modal-dialog">

        <div class="modal-content">
            <h5 class="modal-title">Thêm mới quyền</h5>
            <div class="form-group row pt-2 pb-2 ">
                <label class="col-sm-2 col-form-label fw-semibold">Tên quyền: </label>
                <div class="col-sm-5">
                    <input type="text" class="form-control" id="newNameRole">
                </div>
                
                <div class="block_resource" id="block_resource">
                    <div class="row align-items-center pt-2 pb-2"><div class="col-4 fw-semibold">Quản lí bình luận:</div><div class="col form-check ms-4"><input class="form-check-input" type="checkbox" name="6" value="1"><label class="form-check-label">Xem</label></div><div class="col form-check ms-4"><input class="form-check-input" type="checkbox" name="6" value="2"><label class="form-check-label">Thêm</label></div><div class="col form-check ms-4"><input class="form-check-input" type="checkbox" name="6" value="3"><label class="form-check-label">Sửa</label></div><div class="col form-check ms-4"><input class="form-check-input" type="checkbox" name="6" value="4"><label class="form-check-label">Xóa</label></div><div class="col form-check ms-4"><input class="form-check-input" type="checkbox" name="6" value="6"><label class="form-check-label">Xuất Excel</label></div><div class="col form-check ms-4"><input class="form-check-input" type="checkbox" name="6" value="7"><label class="form-check-label">Xuất PDF</label></div></div>

                </div>


            </div>


            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Hủy</button>
                <button type="button" class="btn btn-danger btn_new-roles">Đồng ý</button>
            </div>
        </div>
    </div>
</div>

<div class="modal fade" id="openModal" tabindex="-1" aria-labelledby="openModalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <input type="hidden" id="remove_role-id">
            <h5 class="modal-title  text-danger" id="openModalLabel">Cảnh báo</h5>

            <div class="modal-body">
              Quyền này sẽ bị xóa và áp dụng đến tất cả User đang có?
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Hủy</button>
                <button type="button" class="btn btn-danger btn_remove-role" id="confirm-open">Đồng ý</button>
            </div>
        </div>
    </div>
</div>
<template id="my-template">
    <swal-title>
        Các user này đang có quyền này đều sẽ được thay đổi?
    </swal-title>
    <swal-icon type="warning" color="red"></swal-icon>

    <swal-button type="cancel">
        Hủy
    </swal-button>
    <swal-button  type="confirm" style="background-color: rgb(220, 53, 69) !important;">
        Đồng ý
    </swal-button>
    <swal-param name="allowEscapeKey" value="false" />
    <swal-param
            name="customClass"
            value='{ "popup": "my-popup" }' />
    <swal-function-param
            name="didOpen"
            value="popup => console.log(popup)" />
</template>
<script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
<script>
    const actionLabels = {
        1: "Xem",
        2: "Thêm",
        8: "Ẩn",
        3: "Sửa",
        4: "Xóa",
        5: "Phản hồi",
        6: "Xuất Excel",
        7: "Xuất PDF",

    }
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
    function loadAllResource(id){
        return new Promise(function (resolve, reject) {
        var block_resource = document.getElementById(id)

        fetch('/loadAllResource', {
            method: 'POST',
            headers: {'Content-Type': 'application/x-www-form-urlencoded'},
        })
            .then(function (response) {
                return response.json();
            })
            .then(function (data) {
                console.log('Dữ liệu nhận được:', data);
                block_resource.innerHTML = ''
                data.list.forEach(function (resource) {
                    // var productHTML = ' <div class="row align-items-center pt-2 pb-2">' +
                    //     ' <div class="col-4 fw-semibold">' + resource.featureName + ': </div>' +
                    //     '  <div class="col form-check ms-4">' +
                    //     '  <input class="form-check-input" type="checkbox"  name ="' + resource.featureID + '" value="1">' +
                    //     '   <label class="form-check-label">Xem</label>' +
                    //     '  </div>' +
                    //     '  <div class="col form-check ms-4">' +
                    //     ' <input class="form-check-input" type="checkbox"  name ="' + resource.featureID + '" value="2">' +
                    //     '  <label class="form-check-label">Thêm</label>' +
                    //     '   </div>' +
                    //     ' <div class="col form-check ms-4">' +
                    //     '   <input class="form-check-input" type="checkbox" name ="' + resource.featureID + '" value="3">' +
                    //     '      <label class="form-check-label">Sửa</label>' +
                    //     '     </div>' +
                    //     '  <div class="col form-check ms-4">' +
                    //     '  <input class="form-check-input" type="checkbox" name ="' + resource.featureID + '" value="4">' +
                    //     '     <label class="form-check-label" >Xóa</label>' +
                    //     '  </div>' +
                    //     '   </div>'


                    var productHTML = '<div class="row align-items-center pt-2 pb-2">';

                    // Add the feature name column
                    productHTML = productHTML + '<div class="col-2 fw-semibold">' + resource.featureName + ':</div>';

                    // Generate checkboxes for each actionID in the resource
                    resource.actionIDs.forEach(function(actionID) {
                        var actionLabel = actionLabels[actionID] || 'Unknown Action';
                        if (actionLabel==="Xuất Excel" || actionLabel==="Nhập Excel" || actionLabel==="Xuất PDF" ){
                            productHTML = productHTML +
                                '<div class="col-2 form-check ms-2">' +
                                '<input class="form-check-input" type="checkbox" name="' + resource.featureID + '" value="' + actionID + '">' +
                                '<label class="form-check-label">' + actionLabel + '</label>' +
                                '</div>';
                        }
                        else{
                            productHTML = productHTML +
                                '<div class="col form-check ms-2">' +
                                '<input class="form-check-input" type="checkbox" name="' + resource.featureID + '" value="' + actionID + '">' +
                                '<label class="form-check-label">' + actionLabel + '</label>' +
                                '</div>';
                        }

                    });

                    // Close the row div
                    productHTML = productHTML + '</div>';



                    block_resource.insertAdjacentHTML('beforeend', productHTML);

                });
                resolve()

            })

        .catch(function (error) {

                console.error('Lỗi:', error);
                alert('Đã xảy ra lỗi, vui lòng thử lại.');
            });
        })
    }
    // them moi
    $(document).ready(function () {
        $(".btn_new").click(function () {
            $("#newNameRole").val("")
            removeCheckedCheckbox()
            loadAllResource("block_resource")

            $("#newModal").modal("show");
        });
    });

    function swal_error() {
        Swal.fire({
            title: "Lỗi!",
            text: "Đã xảy ra lỗi",
            icon: "error",
            confirmButtonText: "Thử lại"
        });
    }
    function swal_success(message) {
        Swal.fire({
            title: "Thành công",
            text: message,
            icon: "success",
            draggable: true,
            confirmButtonText: "Quay về",

        });
    }
    function warning_edit(id){
        Swal.fire({
            template: "#my-template"
        }).then((result) => {
                if (result.isConfirmed) {
                    const grouped = loadCheckbox()
                    const groupLength = Object.keys(grouped).length;
                    if ($("#inputRoleName").val().length == 0) {
                        error_swal("Không được bỏ trống tên quyền.")
                    } else if (groupLength == 0) {
                        error_swal("Chưa có CHECKBOX nào được chọn!")
                    } else {
                        roles = {
                            "roleID": $("#inputRoleID").val(),
                            "roleName": $("#inputRoleName").val(),
                            "roleTick": JSON.stringify(grouped)
                        }
                        console.log(roles)
                        openLoading()
                        $.ajax({
                            url: "/confirmEditRole",
                            type: "POST",
                            contentType: "application/json",
                            data: JSON.stringify(roles),
                            dataType: "json",
                            success: function (response) {
                                if (response.success) {
                                    $("#editModal").modal("hide");
                                    closeLoading()
                                    swal_success("Thay đổi thành công");
                                    fetch('/managementRoles')
                                        .then(response => response.json())
                                        .then(data => {
                                            table.clear();
                                            table.rows.add(data.list);
                                            table.draw();
                                        });

                                } else {
                                    swal_error();
                                }
                            },
                            error: function (xhr) {
                                var res = JSON.parse(xhr.responseText);
                                console.log(res)
                                console.log(res.success)
                                Swal.fire({
                                    title: "Lỗi!",
                                    text: res.message || "Có lỗi xảy ra!",
                                    icon: "error",
                                    confirmButtonText: "Quay lại"
                                });
                            }
                        });

                    }
                }
            });
    }


</script>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<script>
    //managementRoles
</script>


<script>
    function openLoading() {
        Swal.fire({
            allowEscapeKey: false,
            allowOutsideClick: false,
            didOpen: () => {
                Swal.showLoading();
            },

        })
    }

    function closeLoading() {
        Swal.close();
    }
    function loadCheckbox(){
        const grouped = {}
         $('input[type="checkbox"]:checked').each(function () {
            const name = $(this).attr('name');
            const value = $(this).val();

            if (!grouped[name]) {
                grouped[name] = [];
            }

            grouped[name].push(value);
        });
        return grouped

    }

    $('.btn_new-roles').on('click', function () {
        const grouped = loadCheckbox()

        const groupLength = Object.keys(grouped).length;
        if ($("#newNameRole").val().length == 0) {
            error_swal("Không được bỏ trống tên quyền.")
        } else if (groupLength == 0) {
            error_swal("Chưa có CHECKBOX nào được chọn!")
        } else {
            roles = {
                "roleName": $("#newNameRole").val(),
                "roleTick": JSON.stringify(grouped)
            }
            openLoading()
            $.ajax({
                url: "/newRole",
                type: "POST",
                contentType: "application/json",
                data: JSON.stringify(roles),
                dataType: "json",
                success: function (response) {
                    if (response.success) {
                        $("#newModal").modal("hide");
                        closeLoading()
                        swal_success("Tạo mới thành công");
                        fetch('/managementRoles')
                            .then(response => response.json())
                            .then(data => {
                                table.clear();
                                table.rows.add(data.list);
                                table.draw();
                            });

                    } else {
                        swal_error();
                    }
                },
                error: function (xhr) {
                    var res = JSON.parse(xhr.responseText);
                    console.log(res)
                    console.log(res.success)
                    Swal.fire({
                        title: "Lỗi!",
                        text: res.message || "Có lỗi xảy ra!",
                        icon: "error",
                        confirmButtonText: "Quay lại"
                    });
                }
            });

        }

        console.log("Kết quả nhóm theo name:", grouped);
    });


</script>
<script>
    function error_swal(message) {
        Swal.fire({
            title: "Lỗi!",
            text: message,
            icon: "error",
            confirmButtonText: "Quay lại"
        });
    }
</script>
<!-- jQuery -->
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

<!-- DataTables JS -->
<script src="https://cdn.datatables.net/1.13.6/js/jquery.dataTables.min.js"></script>
<script>
    let table
    $(document).ready(function () {

        fetch('/managementRoles')
            .then(response => response.json())
            .then(data => {
                console.log(data)


                table = $('#myTable').DataTable({

                    data: data.list,

                    columns: [
                        {data: 'roleID'},
                        {data: 'roleName'},
                        {
                            data: 'roleID',

                            render: function (data, type, row) {
                                console.log('data:', data);
                                console.log('type:', type);
                                console.log('row:', row);
                                return `
                <button class="btn btn-outline-warning btn-edit" onclick="edit_btn(` + data + `)" data-toggle="modal" data-id="` + data + `">
                  <i class="fa-solid fa-pen-to-square"></i>
                </button>`;
                            }
                        },
                        {

                            data: 'roleID',
                            title: 'Xóa',
                            className: 'd-none d-md-table-cell text-center',
                            render: function (data, type, row) {
                                return `
                <button class="btn btn-outline-danger btn-delete" onclick="remove_btn(` + data + `)" >
                  <i class="fa-solid fa-trash" aria-hidden="true"></i>
                </button>`;
                            }
                        }

                    ]
                });
            })
    });
</script>
<script>
    //xoa
    function remove_btn(data){
        $("#remove_role-id").val(data)

        $("#openModal").modal("show")
    }

    $(document).ready(function () {
        $(document).on("click", ".btn_confirm-edit", function () {
                console.log("chay vao function")
                warning_edit($("#inputRoleID").val())


        })
    });
    $(document).ready(function () {
        $(document).on("click", ".btn_remove-role", function () {
            console.log("da chay vao function")
            console.log( "id:" +document.getElementById("remove_role-id").value)
            var role = {
                roleID:  $("#remove_role-id").val(),
            }
            console.log(role)
            $.ajax({
                url: "/removeRole",
                type: "POST",
                contentType: "application/json",
                data: JSON.stringify(role),
                dataType: "json",
                success: function (response) {
                    if (response.success) {
                        $("#openModal").modal("hide");
                        swal_success("Đã xóa thành công");
                        fetch('/managementRoles')
                            .then(response => response.json())
                            .then(data => {
                                table.clear();
                                table.rows.add(data.list);
                                table.draw();
                            });

                    } else {
                        swal_error();
                    }
                },
                error: function (xhr) {
                    var res = JSON.parse(xhr.responseText);
                    console.log(res)
                    console.log(res.success)
                    Swal.fire({
                        title: "Lỗi!",
                        text: res.message || "Có lỗi xảy ra!",
                        icon: "error",
                        confirmButtonText: "Thử lại"
                    });
                }
            });

        })
    })
    function edit_btn(id){

        loadAllResource("edit_resource")
            .then(function () {
                removeCheckedCheckbox()
                loadRole(id);
            });

        $("#editModal").modal("show")


    }
    function loadRole(id){
        console.log("chay vao fay")
        var role = {
            roleID: id,
        }
        var v =JSON.stringify(role)

        $.ajax({
            url: "/loadRole",
            type: "POST",
            contentType: "application/json",
            data: JSON.stringify(role),
            dataType: "json",
            success: function (response) {
                console.log(response)
              var lists = JSON.parse(response.lists)
                // const keys = Object.keys(lists);
                // console.log(keys)
                console.log("day la list", lists)
                $("#inputRoleName").val(response.roleName)
                $("#inputRoleID").val(response.roleID)

                const keys = Object.keys(lists);
                for (let i = 0; i < keys.length; i++) {
                    const key = keys[i];
                    const arr = lists[key];

                    for (let j = 0; j < arr.length; j++) {
                        console.log("key", key )
                        console.log("value",arr[j]);
                        const checkbox = document.querySelector(`input[type="checkbox"][name="`+key+`"][value="`+arr[j]+`"]`);
                        console.log(`input[type="checkbox"][name="`+key+`"][value="`+arr[j]+`"]`)
                        if (checkbox) {
                            checkbox.checked = true;
                        } else {
                            console.log(`Checkbox not found for name="${key}" and value="${arr[j]}"`);
                        }
                    }
                }

            },
            error: function (xhr) {
                var res = JSON.parse(xhr.responseText);
                console.log(res)
                console.log(res.success)
                Swal.fire({
                    title: "Lỗi!",
                    text: res.message || "Có lỗi xảy ra!",
                    icon: "error",
                    confirmButtonText: "Thử lại"
                });
            }
        });
    }
    function removeCheckedCheckbox(){
        const checkboxes = document.querySelectorAll('input[type="checkbox"]');

        for (let i = 0; i < checkboxes.length; i++) {
            checkboxes[i].checked = false;
        }

    }


</script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/spin.js/2.3.2/spin.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/Ladda/1.0.6/ladda.min.js"></script>
<script src="./assets/js/app.js"></script>
<div class="loader"></div>
<script src="assets/js/scriptAdmin.js"></script>
</body>

</html>

</body>
</html>