<%@ page import="java.util.List" %>
<%@ page import="java.util.ArrayList" %>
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




  <link rel="stylesheet" href="assets/css/layout/styleAdmin.css">
</head>

<body>
  <div class="wrapper">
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
          <a href="userPage.jsp" class="sidebar-link d-flex gap-3">
            <i class="fa-solid fa-person"></i>
            <div>Danh Sách Người Dùng</div>
          </a>
        </li>
        <li class="sidebar-item">
          <a href="./ListProductAdmin" class="sidebar-link d-flex gap-3 ">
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
          <a href="promotionPage.jsp" class="sidebar-link d-flex gap-3">
            <i class="fa-solid fa-gift"></i>
            <div>Danh Sách Khuyến Mãi</div>
          </a>
        </li>
        <li class="sidebar-item">
          <a href="newsPage.jsp" class="sidebar-link d-flex gap-3" id="btn-logout ">
            <i class="fa-solid fa-newspaper"></i>
            <div>Danh Sách Tin Tức</div>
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
    <!-- phần main -->
    <div class="container products-container">
      <div class="row">
        <nav aria-label="breadcrumb" class="productspage-breadcrumb">
          <ul class="breadcrumb">
            <li class="breadcrumb-item"><a href="adminPage.html"><i class="fa-solid fa-house "
                  style="margin:2px ;"></i>Tổng Quan</a></li>

            <li class="breadcrumb-item active" aria-current="page"><i class="fa-solid fa-chair"
                style="margin:2px ;"></i>Danh Sách Sản Phẩm</li>
          </ul>
        </nav>
      </div>
      <!-- phần header -->
      <div class="row header-list">
        <div class="col-md-4 left-header">
          <div class="col-12">
            <div class="name-table">Danh sách sản phẩm</div>
            <div class="d-flex quantity-container">
              <div class="" style="font-size: 1.2rem; font-weight: bold;">Số Lượng:</div>
              <div class="quantity-item badge bg-success">
                <%
                  Object totalProductsObj = request.getAttribute("totalProducts");
                  int numProducts = 0;
                  if (totalProductsObj != null && totalProductsObj instanceof Integer) {
                    numProducts = (Integer) totalProductsObj;
                  }
                %>
                <%=numProducts%>

              </div>
              <div>Sản Phẩm</div>
            </div>
          </div>
        </div>
        <div class="col-md-8 right-header">
          <div class="d-flex">
            <div class="dropdown sort-container justify-content-between align-items-center">
              <div class="d-flex">
                <div class="pt-1">Sắp Xếp Theo:</div>
                <button class="btn btn-sortlist" type="button" style="" id="dropdownMenuButton"
                  data-bs-toggle="dropdown" aria-expanded="false">
                  <i class="fa-solid fa-sort"></i>
                </button>
                <ul class="dropdown-menu" aria-labelledby="dropdownMenuButton">
                  <%  List<String> listCriteria = new ArrayList<>();
                  listCriteria.add("Mặc Định");
                  listCriteria.add("Giá Từ Thấp Đến Cao");
                  listCriteria.add("Giá Từ Cao Đến Thấp");
                  listCriteria.add("Theo Tên");
                  listCriteria.add("Theo Danh Mục");
                  String s = request.getParameter("sortVale");
                    for (String lc : listCriteria) {
                      if (lc.equals(s)){
                  %>
                  <li><a class="dropdown-item" href="ListProductAdmin?sortValue=<%=s%>" data-sort="asc" selected="true" value="<%=s%>"><%=s%></a></li>
                    <%}else{%><li><a class="dropdown-item" href="ListProductAdmin?sortValue=<%=lc%>" data-sort="asc" selected="true" value="<%=lc%>"><%=lc%></a></li>

<%--                  <li><a class="dropdown-item" href="#" data-sort="asc">Mặc định</a></li>--%>
<%--                  <li><a class="dropdown-item" href="#" data-sort="desc">Giá Từ Thấp Đến Cao</a></li>--%>
<%--                  <li><a class="dropdown-item" href="#" data-sort="asc">Giá Từ Cao Đến Thấp</a></li>--%>
<%--                  <li><a class="dropdown-item" href="#" data-sort="desc">Theo Tên</a></li>--%>
<%--                  <li><a class="dropdown-item" href="#" data-sort="desc">Theo Danh Mục</a></li>--%>
                  <%}%>
                  <%}%>
                </ul>
              </div>

            </div>

            <form class="d-flex search-container">
              <input class="form-control custom-search me-2" type="search" placeholder="Tìm kiếm..."
                aria-label="Search">
              <button class="btn btn-search" type="submit"><i class="fa-solid fa-magnifying-glass"></i></button>
            </form>
          </div>

        </div>
      </div>
      <!-- Hai nút thêm và xem sản phẩm đã xóa -->
      <div class="row button-center-container">
        <div class="col-md-6 button-left">
          <button class="btn btn-light btn-primary" id="btn-add"><a href="addProductPage.jsp" style="color: #fff;">Thêm
              Sản Phẩm</a></button>
        </div>
        <div class="col-md-6 button-right d-flex justify-content-end align-items-end">
        </div>
      </div>

      <!-- phần danh sách sản phẩm -->
      <div class="row table-container">
        <div class="col-12">
          <table class="table table-bordered table-striped">
            <thead class="table-dark">
              <tr>
                <th>Mã SP</th>
                <th>Ảnh </th>
                <th>Tên sản phẩm</th>
                <th>Danh Mục chính</th>
                <th>Danh mục Con</th>
                <th>Giá</th>
                <th>Ngày Tạo</th>
                <th>Tồn kho</th>
                <th>Tùy chọn</th>
              </tr>
            </thead>
            <tbody>
            <c:forEach items="${ListProducts}" var="p">
              <tr>
                <td>${p.getProduct().getProductID()}</td>
                <td><img src="${p.getProduct().getThumbnail()}" alt="Image" style="width: 50px; height: 50px;">
                </td> <!-- Thay # bằng ảnh -->
                <td>${p.getProduct().getName()}</td>
                <td>${p.getCategory().getName()}</td>
                <td>${p.getSubCategory().getName()}</td>
                <td>${p.getProduct().getPrice()}đ </td>
                <td>${p.getProduct().getCreateAt()}</td>
                <td>${p.getProduct().getQuanlityStock()}</td>
                <td>
                  <!-- <button class="btn btn-info btn-sm"><i class="fa-solid fa-circle-info"></i></button> -->
                  <a href="editProductPage.jsp"><button class="btn btn-warning btn-sm"><i
                        class="fa-solid fa-pen-to-square"></i></button></a>
                  <button class="btn btn-danger btn-sm btn-delete"><i class="fa-solid fa-trash"></i></button>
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
        <div class="col-md-6 pagination-right d-flex justify-content-end">
          <table>
            <tr>
              <td colspan="10">
                <nav aria-label="Page navigation">
                  <ul class="pagination justify-content-end pagination-menu">
                    <% int numberPage = (int) request.getAttribute("numberPage");%>

                    <li class="page-item"><a class="page-link" href="ListProductAdmin?page=<%=numberPage-1%>">Trước</a></li>
                    <%for(int i = numberPage-1; i <= numberPage+2; i++){
                      if(i<1){
                        continue;
                      }
                      if(i==numberPage){%>
                    <li class="page-item page-item-light"><a class="page-link" href="ListProductAdmin?page=<%=i%>"><%=numberPage%></a></li>
                    <%}else {%><li class="page-item "><a class="page-link" href="ListProductAdmin?page=<%=i%>"><%=i%></a></li>
                    <%}%>
                    <%}%>
                    <li class="page-item"><a class="page-link" href="ListProductAdmin?page=<%=numberPage+1%>">Sau</a></li>
                  </ul>
                </nav>
              </td>
            </tr>
          </table>
        </div>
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
          Bạn có chắc chắn muốn xóa sản phẩm này không?
        </div>
        <div class="modal-footer">
          <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Không</button>
          <button type="button" class="btn btn-danger" id="confirmDeleteBtn">Đồng Ý</button>
        </div>
      </div>
    </div>
  </div>
  <!-- Thêm Popper.js và Bootstrap JS Bundle cho các tính năng JavaScript của Bootstrap -->
  <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.6/dist/umd/popper.min.js"></script>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
  <script src="assets/js/scriptAdmin.js"></script>
</body>

</html>