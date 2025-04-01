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
          <li class="breadcrumb-item"><a href="adminPage.html"><i class="fa-solid fa-house "
                                                                  style="margin:2px ;"></i>Tổng Quan</a></li>

          <li class="breadcrumb-item active" aria-current="page"> <i class="fa-solid fa-newspaper"
                                                                     style="margin:2px ;"></i>Nhật ký hoạt động</li>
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
          <th>Nhãn</th>
          <th>ID người dùng</th>
          <th>Thời gian</th>
          <th>Thao tác</th>
          <th>Dữ liệu trước</th>
          <th>Dữ liệu sau</th>
          <th>Tùy Chọn</th>
        </tr>
        </thead>
        <tbody>
        <!-- Dữ liệu giả -->
        <c:set  var="count" value="0"></c:set>
        <c:forEach items="${listNews}" var="items">
          <c:set  var="count" value="${count+1}"></c:set>

          <tr>
            <td>${count}</td>
            <td>${items.title}</td>

            <td><img src="${items.thumbnail}" alt="Image"
                     style="width: 50px; height: 50px;"></td>
            <td>
              <c:choose>
                <c:when test="${items.newsTypeID ==1}">Bài viết bình thường</c:when>
                <c:when test="${items.newsTypeID ==2}">Bài viết Quảng cáo</c:when>
                <c:otherwise>
                  Không xác định
                </c:otherwise>
              </c:choose>
            </td>

            <td> </td>

            <td>

              <a href="article?id=${items.newsID}"><button class="btn btn-warning btn-sm"><i
                      class="fa-solid fa-pen-to-square"></i></button></a>
              <a href="/removeArticle?id=${items.newsID}">  <button class="btn btn-danger btn-sm btn-delete"><i
                      class="fa-solid fa-trash"></i></button> </a>
            </td>
          </tr>
        </c:forEach>

        </tbody>
      </table>
    </div>
  </div>
  <div class="row pagination-container">
    <div class="col-md-6 pagination-left">

    </div>
    <%--                <div class="col-md-6 pagination-right d-flex justify-content-end">--%>
    <%--                    <table>--%>
    <%--                        <tr>--%>
    <%--                            <td colspan="10">--%>
    <%--                                <nav aria-label="Page navigation">--%>
    <%--                                    <ul class="pagination justify-content-end pagination-menu">--%>
    <%--                                        <li class="page-item"><a class="page-link" href="#">Trước</a></li>--%>
    <%--                                        <li class="page-item"><a class="page-link" href="#">1</a></li>--%>
    <%--                                        <li class="page-item"><a class="page-link" href="#">2</a></li>--%>
    <%--                                        <li class="page-item"><a class="page-link" href="#">3</a></li>--%>
    <%--                                        <li class="page-item"><a class="page-link" href="#">Sau</a></li>--%>
    <%--                                    </ul>--%>
    <%--                                </nav>--%>
    <%--                            </td>--%>
    <%--                        </tr>--%>
    <%--                    </table>--%>
    <%--                </div>--%>
  </div>
</div>
</div>


<!-- Phần modal popup thông báo xác nhận xóa -->
<!-- Modal xác nhận xóa -->
<div class="modal fade" id="deleteModal" tabindex="-1" aria-labelledby="deleteModalLabel" aria-hidden="true">
  <div class="modal-dialog">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title" id="deleteModalLabel">Xác Nhận Xóa</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      <div class="modal-body">
        Bạn có chắc chắn muốn xóa đơn hàng này không?
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Không</button>
        <button type="button" class="btn btn-danger" id="confirmDeleteBtn">Đồng Ý</button>
      </div>
    </div>
  </div>
</div>
<!-- Phần modal popup thông báo xác nhận đơn hàng -->
<!-- Modal xác nhận đơn hàng -->
<div class="modal fade" id="confirmOrderModal" tabindex="-1" aria-labelledby="confirmOrderModalLabel"
     aria-hidden="true">
  <div class="modal-dialog">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title" id="confirmOrderModalLabel">Xác Nhận Đơn Hàng</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      <div class="modal-body">
        Bạn có chắc chắn muốn xác nhận đơn hàng này không?
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Hủy</button>
        <button type="button" class="btn btn-success" id="confirmOrderBtn">Xác Nhận</button>
      </div>
    </div>
  </div>
</div>
<!-- Thêm Popper.js và Bootstrap JS Bundle cho các tính năng JavaScript của Bootstrap -->
<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.6/dist/umd/popper.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script src="assets/js/scriptAdmin.js"></script>
<script>

</script>
<script>
  $(document).ready(function () {
    $('#list').DataTable();
  });
</script>
</body>


</html>