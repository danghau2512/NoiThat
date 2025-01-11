<%@ page import="com.baya.baya_project.Model.SubCategory" %>
<%@ page import="java.util.List" %>
<%@ page import="com.baya.baya_project.service.ProductAdminService" %>
<%@ page import="com.baya.baya_project.Model.Category" %>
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
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/js/fontawesome.min.js">
    <script src="https://kit.fontawesome.com/68512d5542.js" crossorigin="anonymous"></script>

    <link rel="stylesheet" href="assets/css/layout/styleAdmin.css">
</head>

<body>
    <div class="wrapper">
        <jsp:include page="SharedViews/SideBarAdmin.jsp" />
        <!-- phần main -->
        <div class="container addproduct-container">
            <div class="row">
                <nav aria-label="breadcrumb">
                    <ul class="breadcrumb">
                        <li class="breadcrumb-item"><a href="adminPage.html"><i class="fa-solid fa-house "
                                    style="margin:2px ;"></i>Tổng Quan</a></li>
                        <li class="breadcrumb-item"><a href="productsPage.jsp"> <i class="fa-solid fa-chair"
                                                                                   style="margin:2px ;"></i>Danh Sách Sản Phẩm</a></li>
                        <li class="breadcrumb-item active" aria-current="page">Thêm Sản Phẩm</li>
                    </ul>
                </nav>
            </div>
            <div class="row header-addproduct">
                <div class="col-12">
                    <div class="title-addproduct">
                        Thêm Sản Phẩm
                    </div>
                </div>
            </div>
            <div class="row main-addproduct mt-3">
                <form class="form-addproduct d-flex"  action="AddProduct"  method="POST" enctype="multipart/form-data">
                    <div class="col-12 col-md-6 addproduct-form-left">
                        <!-- Ảnh chính -->
                        <div class="mb-1">
                            <div class="form-img-left">
                                <label for="form-img-upload" style="display: block;">Thumbnail </label>
                                <input id="form-img-upload" onchange="chooseFile(this)" name="upload" type="file"
                                    accept=".png, .jpg, .jpeg" required="">
                                <img id="form-img-left" src="" alt="">
                            </div>
                            <!-- Nút thêm -->
                           <!-- Chọn Danh Mục Chính -->
                        <div class="mb-1">
                            <label for="category" class="form-label">Danh Mục Chính</label>
                            <select class="form-select" id="category" name="catefather">
                                <% List<Category> listCate = ProductAdminService.getListCategory();
                                    for(Category c: listCate){%>
                                <option value="<%=c.getCategoryID()%>"><%=c.getName()%></option>
                                <%}%>
                            </select>
                        </div>

<%--                        <!-- Nhập Danh Mục Mới (Hiển thị khi chọn 'Khác') -->--%>
<%--                        <div class="mb-1 new-category-input">--%>
<%--                            <label for="newCategory" class="form-label color-input">Nhập Danh Mục Mới</label>--%>
<%--                            <input type="text" class="form-control" id="newCategory" placeholder="Nhập danh mục mới">--%>
<%--                        </div>--%>

                        <!-- Chọn Danh Mục Con -->
                        <div class="mt-3 mb-1">
                            <label for="subCategory" class="form-label">Danh Mục Con</label>
                            <select class="form-select" id="subCategory" name="catebaby" >
                                <% List<SubCategory> listSub = ProductAdminService.getListSubCategory();
                                    for(SubCategory s: listSub){%>
                                <option value="<%=s.getSubCategoryID()%>"><%=s.getName()%></option>
                                <%}%>
                            </select>
                        </div>


                        <!-- Nhập Danh Mục Con Mới (Hiển thị khi chọn 'Khác') -->
<%--                        <div class="mb-1 new-subcategory-input">--%>
<%--                            <label for="newSubCategory" class="form-label c">Nhập Danh Mục Con Mới</label>--%>
<%--                            <input type="text" class="form-control color-input" id="newSubCategory" placeholder="Nhập danh mục con mới">--%>
<%--                        </div>--%>

                            <!-- Ảnh liên quan -->
<%--                            <div class="mb-1">--%>
<%--                                <label for="related-images" class="form-label">Ảnh liên quan:</label>--%>
<%--                                <input type="file" class="form-control" id="related-images" name="related_images[]" accept="image/*" multiple>--%>
<%--                                <small id="image-help" class="form-text text-muted">thêm 3 ảnh.</small>--%>
<%--                            </div>--%>
                            <div class="wrap">
                                <div class="dandev-reviews">
                                    <div class="form__input form_upload">
                                        <label class="dandev_insert_attach">Thêm hình ảnh liên quan</label>
                                    </div>
                                    <div class="list_attach">
                                        <ul class="dandev_attach_view">
                                        </ul>
                                        <span class="dandev_insert_attach"><i class="dandev-plus">+</i></span>
                                    </div>
                                </div>
                            </div>
                            <div id="related-images-preview" class="mt-2"></div>
                            <% String error = (String) request.getAttribute("Error");%>
                            <span id="insertTextHere" style="color: red; font-style: italic"><%= error != null ? error:""%></span>

                        </div>
                    </div>
                    <div class="col-12 col-md-6 addproduct-form-right">
                              <!-- Tên sản phẩm -->
                              <div class="mb-1">
                                <label for="product-name" class="form-label ">Tên Sản Phẩm</label>
                                <input type="text" class="form-control input-size-addproduct color-input" id="product-name"
                                 name="pname"   placeholder="Nhập tên sản phẩm" value="" required>
                            </div>
                             <!-- Mã sản phẩm-->
                             <div class="mb-1">
                                <label  class="form-label ">Mã Sản Phẩm</label>
                                <input type="text" class="form-control input-size-addproduct color-input" id="codeproduct"
                                  name="pcode"  placeholder="Nhập Mã Sản Phẩm" value="" required>
                            </div>


                            <!-- Mô tả -->
                            <div class="mb-1">
                                <label for="material" class="form-label ">Mô Tả Sản Phẩm</label>
                                <textarea type="text" class="form-control input-size-addproduct color-input" id="dproduct" style="height: 200px;"
                                          name="pdescription"   placeholder="Nhập Mô Tả Sản Phẩm" required></textarea>
                            </div>

                            <!-- Chất liệu -->
                            <div class="mb-1">
                                <%--@declare id="materialproduct"--%><label for="materialproduct" class="form-label ">Chất Liệu</label>
                                <input type="text" class="form-control input-size-addproduct color-input" id="material"
                                       name="pmaterial"  placeholder="Nhập chất liệu sản phẩm" required>
                            </div>
                            <!-- Chất liệu -->
                            <div class="mb-1">
                                <label for="sizeproduct" class="form-label ">Kích Thước</label>
                                <input type="text" class="form-control input-size-addproduct color-input" id="sizeproduct"
                                       name="psize" placeholder="Nhập kích thước sản phẩm" required>
                            </div>

                            <!-- Xuất xứ -->
                            <div class="mb-1">
                                <label for="origin" class="form-label">Xuất Xứ</label>
                                <input type="text" class="form-control input-size-addproduct color-input" id="origin"
                                       name="porigin"  placeholder="Nhập xuất xứ sản phẩm" required>
                            </div>

                            <!-- Số lượng -->
                            <div class="mb-1">
                                <label for="quantity" class="form-label">Số Lượng Trong Kho</label>
                                <input type="number" class="form-control input-size-addproduct color-input" id="quantity"
                                       name="pquanlity"  placeholder="Nhập số lượng sản phẩm" required>
                            </div>

                            <!-- Giá -->
                            <div class="mb-1">
                                <label for="product-price" class="form-label">Giá</label>
                                <input type="number" class="form-control input-size-addproduct color-input" id="product-price"
                                       name="pprice"   placeholder="Nhập giá sản phẩm" required>
                            </div>
                              <!-- ngày tạo -->
                              <div class="mb-1 new-date-input">
                                <label for="createDate" class="form-label">Ngày Tạo</label>
                                <input type="date" class="form-control input-size-addproduct" name="pcreatedate" id="createDate" placeholder="Chọn ngày tạo">
                            </div>

                        <button type="submit" class="btn btn-primary btn-light " style="color: white;" id="btn-addproduct">Thêm Sản Phẩm</button>
                    </div>
                </form>
            </div>
            <div class="row footer-addproduct">

            </div>
        </div>
        <!-- end addproduct-container -->

    </div>
    <!-- Phần modal popup thông báo xác nhận xóa -->
     <!-- Modal xác nhận xóa -->
<div class="modal fade" id="add-modal" tabindex="-1" aria-labelledby="addModalLabel" aria-hidden="true">
    <div class="modal-dialog">
      <div class="modal-content">
        <div class="modal-header">
          <h5 class="modal-title" id="addModalLabel">Xác Nhận Thêm</h5>
          <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
        </div>
        <div class="modal-body">
          Bạn có chắc chắn muốn thêm sản phẩm này không?
        </div>
        <div class="modal-footer">
          <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Không</button>
          <button type="button" class="btn btn-success" id="confirmDeleteBtn">Đồng Ý</button>
        </div>
      </div>
    </div>
  </div>
  <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.6/dist/umd/popper.min.js"></script>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <script src="assets/js/scriptAdmin.js"></script>
    <script>
        // Hiển thị ảnh thumbnail khi chọn file
        function chooseFile(input) {
            const file = input.files[0];
            const imgPreview = document.getElementById('form-img-left');
            const label = document.getElementById('thumbnail-label');

            if (file) {
                const reader = new FileReader();

                reader.onload = function(e) {
                    imgPreview.src = e.target.result;
                    imgPreview.style.display = 'block';
                    label.style.display = 'none';// Hiển thị ảnh sau khi chọn
                };

                reader.readAsDataURL(file);
            }
        }

        // Hiển thị ảnh liên quan khi chọn file
        // Hiển thị ảnh liên quan khi chọn file
        document.getElementById('related-images').addEventListener('change', function(event) {
            const files = event.target.files;
            const fileListContainer = document.getElementById('related-images-preview');

            // Xóa ảnh cũ trước khi hiển thị ảnh mới
            fileListContainer.innerHTML = '';

            // Kiểm tra xem số lượng ảnh có vượt quá 3 hay không
            // Hiển thị ảnh liên quan
            for (let i = 0; i < files.length; i++) {
                const file = files[i];
                const reader = new FileReader();

                reader.onload = function(e) {
                    const imgElement = document.createElement('img');
                    imgElement.src = e.target.result;
                    imgElement.style.width = '100px'; // Đặt kích thước hiển thị ảnh
                    imgElement.style.margin = '5px'; // Thêm khoảng cách giữa các ảnh
                    imgElement.style.border = '1px solid #ddd'; // Thêm đường viền cho ảnh
                    imgElement.style.position = 'relative'; // Để có thể định vị dấu "X"

                    // Tạo dấu "X" để xóa ảnh
                    const deleteBtn = document.createElement('span');
                    deleteBtn.textContent = 'X';
                    deleteBtn.style.position = 'absolute';
                    deleteBtn.style.top = '0';
                    deleteBtn.style.right = '0';
                    deleteBtn.style.color = 'red';
                    deleteBtn.style.cursor = 'pointer';
                    deleteBtn.style.fontSize = '18px';
                    deleteBtn.style.backgroundColor = 'white';
                    deleteBtn.style.borderRadius = '50%';

                    // Thêm sự kiện xóa ảnh khi bấm vào dấu "X"
                    deleteBtn.addEventListener('click', function() {
                        fileListContainer.removeChild(imgElement);
                        fileListContainer.removeChild(deleteBtn); // Xóa dấu "X" khi xóa ảnh
                    });

                    // Thêm dấu "X" vào ảnh
                    imgElement.appendChild(deleteBtn);

                    // Thêm ảnh vào container
                    fileListContainer.appendChild(imgElement);
                };

                reader.readAsDataURL(file);
            }
        });


    </script>
</body>

</html>