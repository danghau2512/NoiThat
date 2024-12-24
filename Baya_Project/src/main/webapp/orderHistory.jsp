<%--
  Created by IntelliJ IDEA.
  User: ASUS
  Date: 12/24/24
  Time: 3:53 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">

<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">

  <title>Giao diện Đơn hàng</title>
  <link href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" rel="stylesheet">

  <link rel="stylesheet" href="./assets/css/layout/basic.css">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css">

  <link rel="stylesheet" href="./assets/css/reset/reset.css">
  <link rel="stylesheet" href="./assets/fonts/stylesheet.css">
  <link rel="stylesheet" href="./assets/css/styles.css">
  <link rel="stylesheet" href="./assets/css/pages/order-history.css">
  <link rel="stylesheet" href="./assets/css/layout/header.css">
  <link rel="stylesheet" href="./assets/css/pages/home.css">
  <link rel="stylesheet" href="./assets/css/layout/footer.css">

  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css">

</head>

<body>
<div class="body_home">
  <jsp:include page="./SharedViews/header.jsp"></jsp:include>
  <div class="grid  bg-while">
    <div class="row">
      <div class="col-md-3 menu-left">
        <div class="avatar">

          <p class="font-weight-bold mt-2">Phuc Lam</p>

        </div>
        <hr>
        <nav>

          <a href="profile.html" class=""><i class="fa-regular fa-user-astronaut icon"></i>
            Tài Khoản Của Tôi</a>
          <a href="#" class="bold active"><i class="fa-solid fa-list icon"></i>
            Đơn Mua</a>
          <a href="#" class="">
            <i class="fa-solid fa-bell icon"></i>
            Thông Báo</a>
        </nav>

      </div>

      <div class="col-md-9">
        <div class="order-content">
          <ul class="mb-3">
            <li class="nav-item">
              <a class="nav-link active" href="#">Tất cả</a>
            </li>
            <li class="nav-item">
              <a class="nav-link" href="#">Chờ xác nhận</a>
            </li>
            <li class="nav-item">
              <a class="nav-link" href="#">Hoàn thành</a>
            </li>
            <li class="nav-item">
              <a class="nav-link" href="#">Đã hủy</a>
            </li>

          </ul>

          <div class="product">
            <div class="des-state">
              <span class=>Sản phẩm:</span>

              <label class="state">Chờ xác nhận</label>

            </div>

            <div class="product-item">
              <img src="./assets/images/product/bawl.jpg" alt="Product" class="product-image mr-3">
              <div>
                <p class="name">Sofa ANNE màu ngẫu nhiên H2.5xD9.5</p>
                <span class="quality">Số lượng x5</span>
              </div>
              <div class="ml-auto text-right infor_price">
                <span class="color-default">3,300₫</span>
                <p class=" color-default">19,500₫</p>
              </div>
            </div>
            <hr>

            <div class="btn-another">
              <button class=" btn-review">Đánh Giá</button>
              <button class=" btn-cancel">Hủy Đơn</button>

            </div>
          </div>

          <div class="product">
            <div class="des-state">
              <span class=>Sản phẩm:</span>

              <label class="state">Hoàn thành</label>
            </div>

            <div class="product-item">
              <img src="./assets/images/product/sofa.jpg" alt="Product" class="product-image mr-3">
              <div>
                <p class="name">Sofa ANNE màu ngẫu nhiên H2.5xD9.5</p>
                <span class="quality">Số lượng x2</span>
              </div>
              <div class="ml-auto text-right infor_price">
                <span class="color-default">2,500,00₫</span>
                <p class=" color-default">5,000,00₫</p>
              </div>
            </div>
            <hr>

            <div class="btn-another">
              <button class=" btn-review">Đánh Giá</button>
              <button class=" btn-cancel">Xác nhận</button>

            </div>
          </div>

          <div class="product">
            <div class="des-state">
              <span class=>Sản phẩm:</span>

              <label class="state">Hoàn thành</label>
            </div>

            <div class="product-item">
              <img src="./assets/images/product/bawl.jpg" alt="Product" class="product-image mr-3">
              <div>
                <p class="name">Sofa ANNE màu ngẫu nhiên H2.5xD9.5</p>
                <span class="quality">Số lượng x5</span>
              </div>
              <div class="ml-auto text-right infor_price">
                <span class="color-default">3,300₫</span>
                <p class=" color-default">19,500₫</p>
              </div>
            </div>
            <hr>

            <div class="btn-another">
              <button class=" btn-review">Đánh Giá</button>
              <button class=" btn-cancel">Xác nhận</button>

            </div>
          </div>


        </div>
      </div>
      <!-- footer  -->

    </div>
  </div>
</div>
<div class="footer">
  <div class="footer-top">
    <div class="newsletter">
      <p>Đăng ký nhận tin</p>
      <div class="newsletter-input">
        <input type="email" placeholder="Nhập email của bạn">
        <button>ĐĂNG KÝ</button>
      </div>
    </div>
    <div class="social">
      <p>Kết nối với chúng tôi</p>
      <div class="social-icons">
        <a href="#"><i class="fab fa-facebook-f"></i></a>
        <a href="#"><i class="fab fa-youtube"></i></a>
      </div>
      <hr>
    </div>
  </div>
  <div class="footer-content">
    <div class="footer-column">
      <h3>CÔNG TY NỘI THẤT BAYA</h3>
      <ul>

        <li>Thương hiệu nội thất và trang trí hàng đầu Việt Nam, góp phần xây dựng thêm nhiều tổ
          ấm mỗi
          ngày.
        </li>
        <li><i class="fa-solid fa-location-dot"></i> Tầng 08, Tòa nhà Pearl Plaza, Số 561A
          Điện Biên
          Phủ,
          Phường 25, Quận Bình Thạnh, Thành phố Hồ
          Chí Minh </li>
        <li><i class="fa-solid fa-phone"></i> 1900 63 64 76</li>
        <li><i class="fa-solid fa-envelope"></i> webshop@baya.vn</li>
      </ul>
    </div>
    <div class="footer-column">
      <h3>VỀ BAYA</h3>
      <ul>
        <li><a href="introduce.html"><i class="fa-solid fa-circle icon-small"></i>Giới thiệu</a></li>
        <li><a href="contact.html"><i class="fa-solid fa-circle icon-small"></i>Liên hệ</a></li>
        <li><a href="#"><i class="fa-solid fa-circle icon-small"></i>Blog</a></li>
        <li><a href="#"><i class="fa-solid fa-circle icon-small"></i>Hệ thống cửa hàng</a></li>
      </ul>
    </div>
    <div class="footer-column">
      <h3>HỖ TRỢ KHÁCH HÀNG</h3>
      <ul>
        <li><a href="#"><i class="fa-solid fa-circle icon-small"></i>Câu hỏi thường gặp</a></li>
        <li><a href="#"><i class="fa-solid fa-circle icon-small"></i>Hướng dẫn đặt hàng</a></li>
        <li><a href="#"><i class="fa-solid fa-circle icon-small"></i>Mua hàng trả góp</a></li>
        <li><a href="#"><i class="fa-solid fa-circle icon-small"></i>Hướng dẫn thanh toán
          VNPAY-QR</a>
        </li>
      </ul>
    </div>
    <div class="footer-column">
      <h3>CHÍNH SÁCH</h3>
      <ul>
        <li><a href="#"><i class="fa-solid fa-circle icon-small "></i>Chính sách bảo hành</a>
        </li>
        <li><a href="#"><i class="fa-solid fa-circle icon-small"></i>Chi phí vận chuyển</a></li>
        <li><a href="#"><i class="fa-solid fa-circle icon-small"></i>Chính sách đổi trả và hoàn
          tiền</a>
        </li>
        <li><a href="#"><i class="fa-solid fa-circle icon-small"></i>Chính sách vận chuyển</a>
        </li>
        <li><a href="#"><i class="fa-solid fa-circle icon-small"></i>Các hình thức thanh
          toán</a></li>
        <li><a href="#"><i class="fa-solid fa-circle icon-small"></i>Chính sách bảo mật thông
          tin</a>
        </li>
      </ul>
    </div>
  </div>
  <div class="footer-bottom">
    <p>Copyright © 2024 Baya. Powered by Nhóm 1</p>
  </div>
</div>
</body>

</html>