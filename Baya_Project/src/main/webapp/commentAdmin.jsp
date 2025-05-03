<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ADMIN</title>
    <link href="https://cdn.lineicons.com/4.0/lineicons.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet"
          integrity="sha384-T3c6CoIi6uLrA9TneNEoa7RxnatzjcDSCmG1MXxSR1GAsXEV/Dwwykc2MPK8M2HN" crossorigin="anonymous">

    <script src="https://kit.fontawesome.com/68512d5542.js" crossorigin="anonymous"></script>

    <link rel="stylesheet" href="//cdn.datatables.net/2.1.8/css/dataTables.dataTables.min.css">
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.1.0/jquery.min.js"></script>
    <script type="text/javascript" src="https://cdn.datatables.net/1.10.16/js/jquery.dataTables.min.js"></script>
    <!-- css data table -->
    <link rel="stylesheet" href="https://cdn.datatables.net/1.13.6/css/dataTables.bootstrap5.min.css">
    <script src="https://cdn.datatables.net/1.13.6/js/dataTables.bootstrap5.min.js"></script>
    <link rel="stylesheet" href="assets/css/layout/styleAdmin.css">
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/html2canvas/1.4.1/html2canvas.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.5.1/jspdf.umd.min.js"></script>
    <link rel="stylesheet" href="assets/css/layout/styleAdmin.css">
    <style>
        <jsp:include page="SharedViews/block_error.jsp" />
    </style>
</head>

<body>
<div class="wrapper">
    <jsp:include page="SharedViews/SideBarAdmin.jsp" />
    <!-- phần main -->
    <div class="container orders-container">
        <div class="row">
            <nav aria-label="breadcrumb" class="orders-breadcrumb">
                <ul class="breadcrumb">
                    <li class="breadcrumb-item"><a href="adminPage.jsp"><i class="fa-solid fa-house " style="margin:2px ;"></i>Tổng Quan</a></li>
                    <li class="breadcrumb-item active" aria-current="page"> <i class="fa-solid fa-newspaper" style="margin:2px ;"></i>Quản lý bình luận</li>
                </ul>
            </nav>
        </div>
        <div class="row table-container">
            <div class="col-12">
                <c:choose>
                    <c:when test="${message!=null}">

                        <div class="block_error " >
                            <p  >${message}</p>

                        </div>


                    </c:when>

                    <c:otherwise>

                    </c:otherwise>
                </c:choose>

            </div>
            <table class="table table-bordered table-striped" id="list">
                <thead class="table-dark">
                <tr>
                    <th>STT</th>
                    <th>ID người dùng</th>
                    <th>Tên người dùng</th>
                    <th>ID sản phẩm</th>
                    <th>Đánh giá</th>
                    <th>Bình luận</th>
                    <th>TG đánh giá</th>
                    <th>Tùy Chọn</th>
                </tr>
                </thead>
                <tbody>
                <c:set var="count" value="0" />
                <c:forEach items="${comlist}" var="com">
                    <c:set var="count" value="${count + 1}" />
                    <tr id="userRow_${com.reviewID}">
                        <td >${count}</td>
                        <td >${com.userID}</td>
                        <td >${com.fullName}</td>
                        <td >${com.productID}</td>
                        <td style="min-width: 120px; white-space: nowrap;">
                            <c:forEach begin="1" end="${com.rating}" var="i">
                                <i class="fa-solid fa-star text-warning" style="font-size: 18px;"></i>
                            </c:forEach>
                        </td>

                        <td >${com.comment}</td>
                        <td >${com.createdAt}</td>
                        <td>
                            <button class="btn btn-danger btn-sm btn-action"
                                    data-bs-toggle="modal"
                                    data-bs-target="#commentModal"
                                    data-id="${com.reviewID}"
                                    data-action="delete"
                                    data-message="Bạn có chắc chắn muốn xóa bình luận này?">
                                <i class="fa-solid fa-trash"></i>
                            </button>
                            <c:choose>
                                <c:when test="${com.hidden == 1}">
                                    <button class="btn btn-success btn-sm btn-action"
                                            data-bs-toggle="modal"
                                            data-bs-target="#commentModal"
                                            data-id="${com.reviewID}"
                                            data-action="unhide"
                                            data-message="Bạn có chắc chắn muốn hiển thị lại bình luận này?">
                                        <i class="fa-solid fa-eye-slash"></i>
                                    </button>
                                </c:when>
                                <c:otherwise>
                                    <button class="btn btn-warning btn-sm btn-action"
                                            data-bs-toggle="modal"
                                            data-bs-target="#commentModal"
                                            data-id="${com.reviewID}"
                                            data-action="hide"
                                            data-message="Bạn có chắc chắn muốn ẩn bình luận này?">
                                        <i class="fa-solid fa-eye"></i>
                                    </button>
                                </c:otherwise>
                            </c:choose>
                        </td>
                    </tr>
                </c:forEach>

                </tbody>
            </table>
            <div class="d-flex justify-content-start mt-3">
                <button class="btn btn-primary btn-print">
                    <i class="fa-solid fa-print"></i> In
                </button>
            </div>
        </div>
    </div>
    <div class="row pagination-container">
        <div class="col-md-6 pagination-left">

        </div>

    </div>
</div>
<!-- Modal Dùng Chung -->
<div class="modal fade" id="commentModal" tabindex="-1" aria-labelledby="commentModalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="commentModalLabel">Xác nhận hành động</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Đóng"></button>
            </div>
            <div class="modal-body" id="commentModalMessage">
                <!-- Nội dung sẽ được cập nhật bằng JavaScript -->
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Không</button>
                <form action="${pageContext.request.contextPath}/comments" method="post" style="display:inline;">
                    <input type="hidden" name="action" id="commentModalAction"/>
                    <input type="hidden" name="id" id="commentModalId"/>
                    <button type="submit" class="btn btn-primary">Đồng ý</button>
                </form>
            </div>
        </div>
    </div>
</div>

<!-- Thêm Popper.js và Bootstrap JS Bundle cho các tính năng JavaScript của Bootstrap -->
<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.6/dist/umd/popper.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script src="assets/js/scriptAdmin.js"></script>

<script>
    //
    document.addEventListener('DOMContentLoaded', function () {
        const actionButtons = document.querySelectorAll('.btn-action');
        const modalMessage = document.getElementById('commentModalMessage');
        const modalId = document.getElementById('commentModalId');
        const modalAction = document.getElementById('commentModalAction');

        actionButtons.forEach(button => {
            button.addEventListener('click', function () {
                const action = this.getAttribute('data-action');
                const id = this.getAttribute('data-id');
                const message = this.getAttribute('data-message');

                modalAction.value = action;
                modalId.value = id;
                modalMessage.textContent = message;
            });
        });
    });

    // in
    $(document).ready(function () {
        let dataTable = $('#list').DataTable();

        $(".btn-print").click(function () {
            dataTable.page.len(-1).draw();

            $("#list th:nth-child(7), #list td:nth-child(7)").hide();

            const tableContent = document.querySelector("#list");

            html2canvas(tableContent, { scale: 2 }).then(canvas => {
                const imgData = canvas.toDataURL("image/png");
                const { jsPDF } = window.jspdf;
                let pdf = new jsPDF('l', 'mm', 'a4');

                let imgWidth = 290;
                let imgHeight = (canvas.height * imgWidth) / canvas.width;

                const pageHeight = pdf.internal.pageSize.height;

                let currentHeight = 0;

                while (currentHeight < canvas.height) {
                    pdf.addImage(imgData, 'PNG', 10, 10 - currentHeight, imgWidth, imgHeight);

                    currentHeight += pageHeight;

                    if (currentHeight < canvas.height) {
                        pdf.addPage();
                    }
                }
                pdf.save("DanhSachLiênHệ.pdf");
                $("#list th:nth-child(7), #list td:nth-child(7)").show();
                dataTable.page.len(10).draw();
            });
        });
    });

</script>
<script>
    $(document).ready(function () {
        $('#list').DataTable();
    });
</script>
</body>


</html>