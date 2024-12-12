<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Siêu thị nội thất Baya</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css">
    <link rel="stylesheet" href="assets/css/reset/reset.css">
    <link rel="stylesheet" href="assets/fonts/stylesheet.css">
    <link rel="stylesheet" href="assets/css/styles.css">
    <link rel="stylesheet" href="assets/css/layout/backToTop.css">
    <link rel="stylesheet" href="assets/css/pages/home.css">
    <link rel="stylesheet" href="assets/css/layout/header.css">
    <link rel="stylesheet" href="assets/css/layout/footer.css">
    <link rel="shortcut icon" href="assets/images/favicons/favicon_logo.png" type="image/x-icon">
    <link rel="stylesheet" href="assets/css/layout/modal.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.1/css/all.min.css"
          integrity="sha512-5Hs3dF2AEPkpNAR7UiOHba+lRSJNeM2ECkwxUIxC1Q/FLycGTbNapWXB4tP889k5T5Ju8fs4b1P5z/iB4nMfSQ=="
          crossorigin="anonymous" referrerpolicy="no-referrer"/>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

</head>

<body>
<div class="container">
    <!-- HEADER  -->
    <div class="header">
        <div class="header_main">


            <div class="header_logo">
                <a href="index.html"><img src="./assets/images/logo/logo-final (3) (1).png" alt="logo"> </a>
            </div>
            <div href="" class="header_item item_category " onclick="openCategory()">

                <div class="item_box ">
                    <i class="fa-solid fa-bars"></i>
                </div>
                <div class="item_content">
                    <p>Danh mục</p>
                </div>

            </div>

            <div class="header_search">
                <button type="submit" class="search_box search_box_color">
                    <i class="fa-solid fa-magnifying-glass"></i>

                </button>

                <input type="text" class="search_input " placeholder="Bạn tìm gì...">


            </div>

            <!-- item header -->

            <a href="cart.html" class="header_item">
                <div class="item_box ">
                    <i class="fa-solid fa-cart-shopping"></i>
                </div>
                <div class="item_content">
                    <p>Giỏ hàng</p>
                </div>
            </a>

            <a href="login.html" class="header_item">

                <div class="item_box ">
                    <i class="fa-regular fa-user color-while"></i>
                </div>
                <div class="item_content">
                    <p>Đăng nhập</p>
                </div>

            </a>
            <a href="storeAddress.html" class="header_address ">
                <div class="address_alpha">
                    <div class="item_box ">
                        <i class="fa-solid fa-location-dot"></i>
                    </div>
                    <div class="item_content">
                        <p>Tp. Hồ Chí Minh</p>
                    </div>
                </div>

                <div class="item_box address_beta ">
                    <i class="fa-solid fa-angle-right"></i>
                </div>
            </a>


        </div>
    </div>
    <!-- end header  -->

    <div class="body_home">

        <div class="main_container">


            <div class="block_top" id="block_top">

                <div class="top_slide">
                    <div class="slides">

                        <img class="slide" src="./assets/images/slide/slide_3_img.jpeg">
                        <img class="slide"
                             src="https://theme.hstatic.net/200000796751/1001266995/14/slide_3_img.jpg?v=69">
                        <img class="slide"
                             src="https://theme.hstatic.net/200000796751/1001266995/14/slide_2_img.jpg?v=66">

                        <img class="slide" src="./assets/images/slide/slide_1_img.jpeg">


                    </div>
                    <div class="close_slides" onclick="closeSlider()">
                        <i class="fa-regular fa-circle-xmark"></i>
                    </div>
                </div>

            </div>
            <div class="block_category bg-while">
                <div class="category_img img_top_left">
                    <img src="https://cdnv2.tgdd.vn/webmwg/2024/ContentMwg/images/noel/2024/dmx/icon-promo-l.png"
                         alt="">
                </div>


                <a class="category_item" href="productSearch.html">
                    <img src="./assets/images/category/banlamviec.png" alt="">
                    <p>Bàn làm việc</p>
                </a>
                <a class="category_item" href="productSearch.html">
                    <img src="./assets/images/category/banlamviec.png" alt="">
                    <p>Bàn làm việc</p>
                </a>
                <a class="category_item" href="productSearch.html">
                    <img src="./assets/images/category/banlamviec.png" alt="">
                    <p>Bàn làm việc</p>
                </a>
                <a class="category_item" href="productSearch.html">
                    <img src="./assets/images/category/banlamviec.png" alt="">
                    <p>Bàn làm việc</p>
                </a>
                <a class="category_item" href="productSearch.html">
                    <img src="./assets/images/category/banlamviec.png" alt="">
                    <p>Bàn làm việc</p>
                </a>
                <a class="category_item" href="productSearch.html">
                    <img src="./assets/images/category/banlamviec.png" alt="">
                    <p>Bàn làm việc</p>
                </a>
                <a class="category_item" href="productSearch.html">
                    <img src="./assets/images/category/banlamviec.png" alt="">
                    <p>Bàn làm việc</p>
                </a>
                <a class="category_item" href="productSearch.html">
                    <img src="./assets/images/category/banlamviec.png" alt="">
                    <p>Bàn làm việc</p>
                </a>
                <a class="category_item" href="productSearch.html">
                    <img src="./assets/images/category/banlamviec.png" alt="">
                    <p>Bàn làm việc</p>
                </a>
                <a class="category_item" href="productSearch.html">
                    <img src="./assets/images/category/banlamviec.png" alt="">
                    <p>Bàn làm việc</p>
                </a>
                <a class="category_item" href="productSearch.html">
                    <img src="./assets/images/category/banlamviec.png" alt="">
                    <p>Bàn làm việc</p>
                </a>
                <a class="category_item" href="productSearch.html">
                    <img src="./assets/images/category/banlamviec.png" alt="">
                    <p>Bàn làm việc</p>
                </a>
                <a class="category_item" href="productSearch.html">
                    <img src="./assets/images/category/banlamviec.png" alt="">
                    <p>Bàn làm việc</p>
                </a>
                <a class="category_item" href="productSearch.html">
                    <img src="./assets/images/category/banlamviec.png" alt="">
                    <p>Bàn làm việc</p>
                </a>
                <a class="category_item" href="productSearch.html">
                    <img src="./assets/images/category/banlamviec.png" alt="">
                    <p>Bàn làm việc</p>
                </a>
                <a class="category_item" href="productSearch.html">
                    <img src="./assets/images/category/banlamviec.png" alt="">
                    <p>Tất cả sản phẩm</p>
                </a>


                <div class="category_img img_right_bottom">
                    <img src="https://cdnv2.tgdd.vn/webmwg/2024/ContentMwg/images/noel/2024/dmx/icon-promo-r.png"
                         alt="">
                </div>


            </div>

            <div class="block_sale">
                <div class="sale_title">
                    <div class="title-alpha">
                        <img src="https://cdn2.cellphones.com.vn/x/media/catalog/product/b/f/bf2024__title_flashsale.png"
                             alt="banner">
                    </div>


                </div>
                <div class="product_list">
                    <div class="product_card" onclick="goToProDetail()">
                        <div class="card_image">
                            <img src="https://product.hstatic.net/200000065946/product/pro_mau_tu_nhien_noi_that_moho_ghe_sofa_go_vline_1_19dcd6f51c9a452cb3647ae432b20e0f_master.jpg"
                                 alt="product">
                        </div>
                        <div class="card_tilte">
                            <h4>Ghế Sofa góc hiện đại HOBRO</h4>
                        </div>

                        <p class="card_price-show">1.900.000đ</p>

                        <div class="card_price-discount">
                            <p class="card_price-through">2.400.000đ</p>
                            <b>-10%</b>
                        </div>


                        <div class="card_bottom">
                            <div class="card_vote">
                                <i class="fa-solid fa-star"></i>
                                <p class="magin-right">4.2</p>
                                <p>(
                                <p>187</p>)</p>

                            </div>
                            <div class="card_add-cart">
                                <i class="fa-solid fa-cart-arrow-down">

                                </i>

                            </div>

                        </div>

                    </div>
                    <div class="product_card" onclick="goToProDetail()">
                        <div class="card_image">
                            <img src="https://product.hstatic.net/200000065946/product/pro_mau_tu_nhien_noi_that_moho_ghe_sofa_go_vline_1_19dcd6f51c9a452cb3647ae432b20e0f_master.jpg"
                                 alt="product">
                        </div>
                        <div class="card_tilte">
                            <h4>Ghế Sofa góc hiện đại HOBRO</h4>
                        </div>

                        <p class="card_price-show">1.900.000đ</p>

                        <div class="card_price-discount">
                            <p class="card_price-through">2.400.000đ</p>
                            <b>-10%</b>
                        </div>


                        <div class="card_bottom">
                            <div class="card_vote">
                                <i class="fa-solid fa-star"></i>
                                <p class="magin-right">4.2</p>
                                <p>(
                                <p>187</p>)</p>

                            </div>
                            <div class="card_add-cart">
                                <i class="fa-solid fa-cart-arrow-down">

                                </i>

                            </div>

                        </div>

                    </div>
                    <div class="product_card" onclick="goToProDetail()">
                        <div class="card_image">
                            <img src="https://product.hstatic.net/200000065946/product/pro_mau_tu_nhien_noi_that_moho_ghe_sofa_go_vline_1_19dcd6f51c9a452cb3647ae432b20e0f_master.jpg"
                                 alt="product">
                        </div>
                        <div class="card_tilte">
                            <h4>Ghế Sofa góc hiện đại HOBRO</h4>
                        </div>

                        <p class="card_price-show">1.900.000đ</p>

                        <div class="card_price-discount">
                            <p class="card_price-through">2.400.000đ</p>
                            <b>-10%</b>
                        </div>


                        <div class="card_bottom">
                            <div class="card_vote">
                                <i class="fa-solid fa-star"></i>
                                <p class="magin-right">4.2</p>
                                <p>(
                                <p>187</p>)</p>

                            </div>
                            <div class="card_add-cart">
                                <i class="fa-solid fa-cart-arrow-down">

                                </i>

                            </div>

                        </div>

                    </div>
                    <div class="product_card" onclick="goToProDetail()">
                        <div class="card_image">
                            <img src="https://product.hstatic.net/200000065946/product/pro_mau_tu_nhien_noi_that_moho_ghe_sofa_go_vline_1_19dcd6f51c9a452cb3647ae432b20e0f_master.jpg"
                                 alt="product">
                        </div>
                        <div class="card_tilte">
                            <h4>Ghế Sofa góc hiện đại HOBRO</h4>
                        </div>

                        <p class="card_price-show">1.900.000đ</p>

                        <div class="card_price-discount">
                            <p class="card_price-through">2.400.000đ</p>
                            <b>-10%</b>
                        </div>


                        <div class="card_bottom">
                            <div class="card_vote">
                                <i class="fa-solid fa-star"></i>
                                <p class="magin-right">4.2</p>
                                <p>(
                                <p>187</p>)</p>

                            </div>
                            <div class="card_add-cart">
                                <i class="fa-solid fa-cart-arrow-down">

                                </i>

                            </div>

                        </div>

                    </div>
                    <div class="product_card" onclick="goToProDetail()">
                        <div class="card_image">
                            <img src="https://product.hstatic.net/200000065946/product/pro_mau_tu_nhien_noi_that_moho_ghe_sofa_go_vline_1_19dcd6f51c9a452cb3647ae432b20e0f_master.jpg"
                                 alt="product">
                        </div>
                        <div class="card_tilte">
                            <h4>Ghế Sofa góc hiện đại HOBRO</h4>
                        </div>

                        <p class="card_price-show">1.900.000đ</p>

                        <div class="card_price-discount">
                            <p class="card_price-through">2.400.000đ</p>
                            <b>-10%</b>
                        </div>


                        <div class="card_bottom">
                            <div class="card_vote">
                                <i class="fa-solid fa-star"></i>
                                <p class="magin-right">4.2</p>
                                <p>(
                                <p>187</p>)</p>

                            </div>
                            <div class="card_add-cart">
                                <i class="fa-solid fa-cart-arrow-down">

                                </i>

                            </div>

                        </div>

                    </div>
                    <div class="product_card" onclick="goToProDetail()">
                        <div class="card_image">
                            <img src="https://product.hstatic.net/200000065946/product/pro_mau_tu_nhien_noi_that_moho_ghe_sofa_go_vline_1_19dcd6f51c9a452cb3647ae432b20e0f_master.jpg"
                                 alt="product">
                        </div>
                        <div class="card_tilte">
                            <h4>Ghế Sofa góc hiện đại HOBRO</h4>
                        </div>

                        <p class="card_price-show">1.900.000đ</p>

                        <div class="card_price-discount">
                            <p class="card_price-through">2.400.000đ</p>
                            <b>-10%</b>
                        </div>


                        <div class="card_bottom">
                            <div class="card_vote">
                                <i class="fa-solid fa-star"></i>
                                <p class="magin-right">4.2</p>
                                <p>(
                                <p>187</p>)</p>

                            </div>
                            <div class="card_add-cart">
                                <i class="fa-solid fa-cart-arrow-down">

                                </i>

                            </div>

                        </div>

                    </div>
                    <div class="product_card" onclick="goToProDetail()">
                        <div class="card_image">
                            <img src="https://product.hstatic.net/200000065946/product/pro_mau_tu_nhien_noi_that_moho_ghe_sofa_go_vline_1_19dcd6f51c9a452cb3647ae432b20e0f_master.jpg"
                                 alt="product">
                        </div>
                        <div class="card_tilte">
                            <h4>Ghế Sofa góc hiện đại HOBRO</h4>
                        </div>

                        <p class="card_price-show">1.900.000đ</p>

                        <div class="card_price-discount">
                            <p class="card_price-through">2.400.000đ</p>
                            <b>-10%</b>
                        </div>


                        <div class="card_bottom">
                            <div class="card_vote">
                                <i class="fa-solid fa-star"></i>
                                <p class="magin-right">4.2</p>
                                <p>(
                                <p>187</p>)</p>

                            </div>
                            <div class="card_add-cart">
                                <i class="fa-solid fa-cart-arrow-down">

                                </i>

                            </div>

                        </div>

                    </div>
                    <div class="product_card" onclick="goToProDetail()">
                        <div class="card_image">
                            <img src="https://product.hstatic.net/200000065946/product/pro_mau_tu_nhien_noi_that_moho_ghe_sofa_go_vline_1_19dcd6f51c9a452cb3647ae432b20e0f_master.jpg"
                                 alt="product">
                        </div>
                        <div class="card_tilte">
                            <h4>Ghế Sofa góc hiện đại HOBRO</h4>
                        </div>

                        <p class="card_price-show">1.900.000đ</p>

                        <div class="card_price-discount">
                            <p class="card_price-through">2.400.000đ</p>
                            <b>-10%</b>
                        </div>


                        <div class="card_bottom">
                            <div class="card_vote">
                                <i class="fa-solid fa-star"></i>
                                <p class="magin-right">4.2</p>
                                <p>(
                                <p>187</p>)</p>

                            </div>
                            <div class="card_add-cart">
                                <i class="fa-solid fa-cart-arrow-down">

                                </i>

                            </div>

                        </div>

                    </div>
                    <div class="product_card" onclick="goToProDetail()">
                        <div class="card_image">
                            <img src="https://product.hstatic.net/200000065946/product/pro_mau_tu_nhien_noi_that_moho_ghe_sofa_go_vline_1_19dcd6f51c9a452cb3647ae432b20e0f_master.jpg"
                                 alt="product">
                        </div>
                        <div class="card_tilte">
                            <h4>Ghế Sofa góc hiện đại HOBRO</h4>
                        </div>

                        <p class="card_price-show">1.900.000đ</p>

                        <div class="card_price-discount">
                            <p class="card_price-through">2.400.000đ</p>
                            <b>-10%</b>
                        </div>


                        <div class="card_bottom">
                            <div class="card_vote">
                                <i class="fa-solid fa-star"></i>
                                <p class="magin-right">4.2</p>
                                <p>(
                                <p>187</p>)</p>

                            </div>
                            <div class="card_add-cart">
                                <i class="fa-solid fa-cart-arrow-down">

                                </i>

                            </div>

                        </div>

                    </div>
                    <div class="product_card" onclick="goToProDetail()">
                        <div class="card_image">
                            <img src="https://product.hstatic.net/200000065946/product/pro_mau_tu_nhien_noi_that_moho_ghe_sofa_go_vline_1_19dcd6f51c9a452cb3647ae432b20e0f_master.jpg"
                                 alt="product">
                        </div>
                        <div class="card_tilte">
                            <h4>Ghế Sofa góc hiện đại HOBRO</h4>
                        </div>

                        <p class="card_price-show">1.900.000đ</p>

                        <div class="card_price-discount">
                            <p class="card_price-through">2.400.000đ</p>
                            <b>-10%</b>
                        </div>


                        <div class="card_bottom">
                            <div class="card_vote">
                                <i class="fa-solid fa-star"></i>
                                <p class="magin-right">4.2</p>
                                <p>(
                                <p>187</p>)</p>

                            </div>
                            <div class="card_add-cart">
                                <i class="fa-solid fa-cart-arrow-down">

                                </i>

                            </div>

                        </div>

                    </div>


                </div>
                <div class="view-more_sale">
                    <a href="productSearch.html">Xem tất cả sản phẩm <i class="fa-solid fa-chevron-right"></i></a>
                </div>
            </div>

            <div class="block_product bg-while">
                <div class="product_list_title">
                    <h3>Sản phẩm bán chạy nhất</h3>


                </div>
                <div class="product_list sale_list">
                    <div class="product_card" onclick="goToProDetail()">
                        <div class="card_image">
                            <img src="https://product.hstatic.net/200000065946/product/pro_mau_tu_nhien_noi_that_moho_ghe_sofa_go_vline_1_19dcd6f51c9a452cb3647ae432b20e0f_master.jpg"
                                 alt="product">
                        </div>
                        <div class="card_tilte">
                            <h4>Ghế Sofa góc hiện đại HOBRO</h4>
                        </div>

                        <p class="card_price-show">1.900.000đ</p>

                        <div class="card_price-discount">
                            <p class="card_price-through">2.400.000đ</p>
                            <b>-10%</b>
                        </div>


                        <div class="card_bottom">
                            <div class="card_vote">
                                <i class="fa-solid fa-star"></i>
                                <p class="magin-right">4.2</p>
                                <p>(
                                <p>187</p>)</p>

                            </div>
                            <div class="card_add-cart">
                                <i class="fa-solid fa-cart-arrow-down">

                                </i>

                            </div>

                        </div>

                    </div>
                    <div class="product_card" onclick="goToProDetail()">
                        <div class="card_image">
                            <img src="https://product.hstatic.net/200000065946/product/pro_mau_tu_nhien_noi_that_moho_ghe_sofa_go_vline_1_19dcd6f51c9a452cb3647ae432b20e0f_master.jpg"
                                 alt="product">
                        </div>
                        <div class="card_tilte">
                            <h4>Ghế Sofa góc hiện đại HOBRO</h4>
                        </div>

                        <p class="card_price-show">1.900.000đ</p>

                        <div class="card_price-discount">
                            <p class="card_price-through">2.400.000đ</p>
                            <b>-10%</b>
                        </div>


                        <div class="card_bottom">
                            <div class="card_vote">
                                <i class="fa-solid fa-star"></i>
                                <p class="magin-right">4.2</p>
                                <p>(
                                <p>187</p>)</p>

                            </div>
                            <div class="card_add-cart">
                                <i class="fa-solid fa-cart-arrow-down">

                                </i>

                            </div>

                        </div>

                    </div>

                    <div class="product_card" onclick="goToProDetail()">
                        <div class="card_image">
                            <img src="https://product.hstatic.net/200000065946/product/pro_mau_tu_nhien_noi_that_moho_ghe_sofa_go_vline_1_19dcd6f51c9a452cb3647ae432b20e0f_master.jpg"
                                 alt="product">
                        </div>
                        <div class="card_tilte">
                            <h4>Ghế Sofa góc hiện đại HOBRO</h4>
                        </div>

                        <p class="card_price-show">1.900.000đ</p>

                        <div class="card_price-discount">
                            <p class="card_price-through">2.400.000đ</p>
                            <b>-10%</b>
                        </div>


                        <div class="card_bottom">
                            <div class="card_vote">
                                <i class="fa-solid fa-star"></i>
                                <p class="magin-right">4.2</p>
                                <p>(
                                <p>187</p>)</p>

                            </div>
                            <div class="card_add-cart">
                                <i class="fa-solid fa-cart-arrow-down">

                                </i>

                            </div>

                        </div>

                    </div>
                    <div class="product_card" onclick="goToProDetail()">
                        <div class="card_image">
                            <img src="https://product.hstatic.net/200000065946/product/pro_mau_tu_nhien_noi_that_moho_ghe_sofa_go_vline_1_19dcd6f51c9a452cb3647ae432b20e0f_master.jpg"
                                 alt="product">
                        </div>
                        <div class="card_tilte">
                            <h4>Ghế Sofa góc hiện đại HOBRO</h4>
                        </div>

                        <p class="card_price-show">1.900.000đ</p>

                        <div class="card_price-discount">
                            <p class="card_price-through">2.400.000đ</p>
                            <b>-10%</b>
                        </div>


                        <div class="card_bottom">
                            <div class="card_vote">
                                <i class="fa-solid fa-star"></i>
                                <p class="magin-right">4.2</p>
                                <p>(
                                <p>187</p>)</p>

                            </div>
                            <div class="card_add-cart">
                                <i class="fa-solid fa-cart-arrow-down">

                                </i>

                            </div>

                        </div>

                    </div>
                    <div class="product_card" onclick="goToProDetail()">
                        <div class="card_image">
                            <img src="https://product.hstatic.net/200000065946/product/pro_mau_tu_nhien_noi_that_moho_ghe_sofa_go_vline_1_19dcd6f51c9a452cb3647ae432b20e0f_master.jpg"
                                 alt="product">
                        </div>
                        <div class="card_tilte">
                            <h4>Ghế Sofa góc hiện đại HOBRO</h4>
                        </div>

                        <p class="card_price-show">1.900.000đ</p>

                        <div class="card_price-discount">
                            <p class="card_price-through">2.400.000đ</p>
                            <b>-10%</b>
                        </div>


                        <div class="card_bottom">
                            <div class="card_vote">
                                <i class="fa-solid fa-star"></i>
                                <p class="magin-right">4.2</p>
                                <p>(
                                <p>187</p>)</p>

                            </div>
                            <div class="card_add-cart">
                                <i class="fa-solid fa-cart-arrow-down">

                                </i>

                            </div>

                        </div>

                    </div>

                    <div class="product_card" onclick="goToProDetail()">
                        <div class="card_image">
                            <img src="https://product.hstatic.net/200000065946/product/pro_mau_tu_nhien_noi_that_moho_ghe_sofa_go_vline_1_19dcd6f51c9a452cb3647ae432b20e0f_master.jpg"
                                 alt="product">
                        </div>
                        <div class="card_tilte">
                            <h4>Ghế Sofa góc hiện đại HOBRO</h4>
                        </div>

                        <p class="card_price-show">1.900.000đ</p>

                        <div class="card_price-discount">
                            <p class="card_price-through">2.400.000đ</p>
                            <b>-10%</b>
                        </div>


                        <div class="card_bottom">
                            <div class="card_vote">
                                <i class="fa-solid fa-star"></i>
                                <p class="magin-right">4.2</p>
                                <p>(
                                <p>187</p>)</p>

                            </div>
                            <div class="card_add-cart">
                                <i class="fa-solid fa-cart-arrow-down">

                                </i>

                            </div>

                        </div>

                    </div>
                    <div class="product_card" onclick="goToProDetail()">
                        <div class="card_image">
                            <img src="https://product.hstatic.net/200000065946/product/pro_mau_tu_nhien_noi_that_moho_ghe_sofa_go_vline_1_19dcd6f51c9a452cb3647ae432b20e0f_master.jpg"
                                 alt="product">
                        </div>
                        <div class="card_tilte">
                            <h4>Ghế Sofa góc hiện đại HOBRO</h4>
                        </div>

                        <p class="card_price-show">1.900.000đ</p>

                        <div class="card_price-discount">
                            <p class="card_price-through">2.400.000đ</p>
                            <b>-10%</b>
                        </div>


                        <div class="card_bottom">
                            <div class="card_vote">
                                <i class="fa-solid fa-star"></i>
                                <p class="magin-right">4.2</p>
                                <p>(
                                <p>187</p>)</p>

                            </div>
                            <div class="card_add-cart">
                                <i class="fa-solid fa-cart-arrow-down">

                                </i>

                            </div>

                        </div>

                    </div>
                    <div class="product_card" onclick="goToProDetail()">
                        <div class="card_image">
                            <img src="https://product.hstatic.net/200000065946/product/pro_mau_tu_nhien_noi_that_moho_ghe_sofa_go_vline_1_19dcd6f51c9a452cb3647ae432b20e0f_master.jpg"
                                 alt="product">
                        </div>
                        <div class="card_tilte">
                            <h4>Ghế Sofa góc hiện đại HOBRO</h4>
                        </div>

                        <p class="card_price-show">1.900.000đ</p>

                        <div class="card_price-discount">
                            <p class="card_price-through">2.400.000đ</p>
                            <b>-10%</b>
                        </div>


                        <div class="card_bottom">
                            <div class="card_vote">
                                <i class="fa-solid fa-star"></i>
                                <p class="magin-right">4.2</p>
                                <p>(
                                <p>187</p>)</p>

                            </div>
                            <div class="card_add-cart">
                                <i class="fa-solid fa-cart-arrow-down">

                                </i>

                            </div>

                        </div>

                    </div>

                    <div class="product_card" onclick="goToProDetail()">
                        <div class="card_image">
                            <img src="https://product.hstatic.net/200000065946/product/pro_mau_tu_nhien_noi_that_moho_ghe_sofa_go_vline_1_19dcd6f51c9a452cb3647ae432b20e0f_master.jpg"
                                 alt="product">
                        </div>
                        <div class="card_tilte">
                            <h4>Ghế Sofa góc hiện đại HOBRO</h4>
                        </div>

                        <p class="card_price-show">1.900.000đ</p>

                        <div class="card_price-discount">
                            <p class="card_price-through">2.400.000đ</p>
                            <b>-10%</b>
                        </div>


                        <div class="card_bottom">
                            <div class="card_vote">
                                <i class="fa-solid fa-star"></i>
                                <p class="magin-right">4.2</p>
                                <p>(
                                <p>187</p>)</p>

                            </div>
                            <div class="card_add-cart">
                                <i class="fa-solid fa-cart-arrow-down">

                                </i>

                            </div>

                        </div>

                    </div>
                    <div class="product_card" onclick="goToProDetail()">
                        <div class="card_image">
                            <img src="https://product.hstatic.net/200000065946/product/pro_mau_tu_nhien_noi_that_moho_ghe_sofa_go_vline_1_19dcd6f51c9a452cb3647ae432b20e0f_master.jpg"
                                 alt="product">
                        </div>
                        <div class="card_tilte">
                            <h4>Ghế Sofa góc hiện đại HOBRO</h4>
                        </div>

                        <p class="card_price-show">1.900.000đ</p>

                        <div class="card_price-discount">
                            <p class="card_price-through">2.400.000đ</p>
                            <b>-10%</b>
                        </div>


                        <div class="card_bottom">
                            <div class="card_vote">
                                <i class="fa-solid fa-star"></i>
                                <p class="magin-right">4.2</p>
                                <p>(
                                <p>187</p>)</p>

                            </div>
                            <div class="card_add-cart">
                                <i class="fa-solid fa-cart-arrow-down">

                                </i>

                            </div>

                        </div>

                    </div>

                </div>
                <div class="view-more">
                    <a href="productSearch.html">Xem tất cả sản phẩm <i class="fa-solid fa-chevron-right"></i></a>
                </div>
            </div>
            <div class="block_product bg-while">
                <div class="product_list_title">
                    <h3>Sản phẩm xem nhiều</h3>


                </div>
                <div class="product_list sale_list">

                    <div class="product_card" onclick="goToProDetail()">
                        <div class="card_image">
                            <img src="https://product.hstatic.net/200000065946/product/pro_mau_tu_nhien_noi_that_moho_ghe_sofa_go_vline_1_19dcd6f51c9a452cb3647ae432b20e0f_master.jpg"
                                 alt="product">
                        </div>
                        <div class="card_tilte">
                            <h4>Ghế Sofa góc hiện đại HOBRO</h4>
                        </div>

                        <p class="card_price-show">1.900.000đ</p>

                        <div class="card_price-discount">
                            <p class="card_price-through">2.400.000đ</p>
                            <b>-10%</b>
                        </div>


                        <div class="card_bottom">
                            <div class="card_vote">
                                <i class="fa-solid fa-star"></i>
                                <p class="magin-right">4.2</p>
                                <p>(
                                <p>187</p>)</p>

                            </div>
                            <div class="card_add-cart">
                                <i class="fa-solid fa-cart-arrow-down">

                                </i>

                            </div>

                        </div>

                    </div>
                    <div class="product_card" onclick="goToProDetail()">
                        <div class="card_image">
                            <img src="https://product.hstatic.net/200000065946/product/pro_mau_tu_nhien_noi_that_moho_ghe_sofa_go_vline_1_19dcd6f51c9a452cb3647ae432b20e0f_master.jpg"
                                 alt="product">
                        </div>
                        <div class="card_tilte">
                            <h4>Ghế Sofa góc hiện đại HOBRO</h4>
                        </div>

                        <p class="card_price-show">1.900.000đ</p>

                        <div class="card_price-discount">
                            <p class="card_price-through">2.400.000đ</p>
                            <b>-10%</b>
                        </div>


                        <div class="card_bottom">
                            <div class="card_vote">
                                <i class="fa-solid fa-star"></i>
                                <p class="magin-right">4.2</p>
                                <p>(
                                <p>187</p>)</p>

                            </div>
                            <div class="card_add-cart">
                                <i class="fa-solid fa-cart-arrow-down">

                                </i>

                            </div>

                        </div>

                    </div>
                    <div class="product_card" onclick="goToProDetail()">
                        <div class="card_image">
                            <img src="https://product.hstatic.net/200000065946/product/pro_mau_tu_nhien_noi_that_moho_ghe_sofa_go_vline_1_19dcd6f51c9a452cb3647ae432b20e0f_master.jpg"
                                 alt="product">
                        </div>
                        <div class="card_tilte">
                            <h4>Ghế Sofa góc hiện đại HOBRO</h4>
                        </div>

                        <p class="card_price-show">1.900.000đ</p>

                        <div class="card_price-discount">
                            <p class="card_price-through">2.400.000đ</p>
                            <b>-10%</b>
                        </div>


                        <div class="card_bottom">
                            <div class="card_vote">
                                <i class="fa-solid fa-star"></i>
                                <p class="magin-right">4.2</p>
                                <p>(
                                <p>187</p>)</p>

                            </div>
                            <div class="card_add-cart">
                                <i class="fa-solid fa-cart-arrow-down">

                                </i>

                            </div>

                        </div>

                    </div>
                    <div class="product_card" onclick="goToProDetail()">
                        <div class="card_image">
                            <img src="https://product.hstatic.net/200000065946/product/pro_mau_tu_nhien_noi_that_moho_ghe_sofa_go_vline_1_19dcd6f51c9a452cb3647ae432b20e0f_master.jpg"
                                 alt="product">
                        </div>
                        <div class="card_tilte">
                            <h4>Ghế Sofa góc hiện đại HOBRO</h4>
                        </div>

                        <p class="card_price-show">1.900.000đ</p>

                        <div class="card_price-discount">
                            <p class="card_price-through">2.400.000đ</p>
                            <b>-10%</b>
                        </div>


                        <div class="card_bottom">
                            <div class="card_vote">
                                <i class="fa-solid fa-star"></i>
                                <p class="magin-right">4.2</p>
                                <p>(
                                <p>187</p>)</p>

                            </div>
                            <div class="card_add-cart">
                                <i class="fa-solid fa-cart-arrow-down">

                                </i>

                            </div>

                        </div>

                    </div>
                    <div class="product_card" onclick="goToProDetail()">
                        <div class="card_image">
                            <img src="https://product.hstatic.net/200000065946/product/pro_mau_tu_nhien_noi_that_moho_ghe_sofa_go_vline_1_19dcd6f51c9a452cb3647ae432b20e0f_master.jpg"
                                 alt="product">
                        </div>
                        <div class="card_tilte">
                            <h4>Ghế Sofa góc hiện đại HOBRO</h4>
                        </div>

                        <p class="card_price-show">1.900.000đ</p>

                        <div class="card_price-discount">
                            <p class="card_price-through">2.400.000đ</p>
                            <b>-10%</b>
                        </div>


                        <div class="card_bottom">
                            <div class="card_vote">
                                <i class="fa-solid fa-star"></i>
                                <p class="magin-right">4.2</p>
                                <p>(
                                <p>187</p>)</p>

                            </div>
                            <div class="card_add-cart">
                                <i class="fa-solid fa-cart-arrow-down">

                                </i>

                            </div>

                        </div>

                    </div>
                    <div class="product_card" onclick="goToProDetail()">
                        <div class="card_image">
                            <img src="https://product.hstatic.net/200000065946/product/pro_mau_tu_nhien_noi_that_moho_ghe_sofa_go_vline_1_19dcd6f51c9a452cb3647ae432b20e0f_master.jpg"
                                 alt="product">
                        </div>
                        <div class="card_tilte">
                            <h4>Ghế Sofa góc hiện đại HOBRO</h4>
                        </div>

                        <p class="card_price-show">1.900.000đ</p>

                        <div class="card_price-discount">
                            <p class="card_price-through">2.400.000đ</p>
                            <b>-10%</b>
                        </div>


                        <div class="card_bottom">
                            <div class="card_vote">
                                <i class="fa-solid fa-star"></i>
                                <p class="magin-right">4.2</p>
                                <p>(
                                <p>187</p>)</p>

                            </div>
                            <div class="card_add-cart">
                                <i class="fa-solid fa-cart-arrow-down">

                                </i>

                            </div>

                        </div>

                    </div>
                    <div class="product_card" onclick="goToProDetail()">
                        <div class="card_image">
                            <img src="https://product.hstatic.net/200000065946/product/pro_mau_tu_nhien_noi_that_moho_ghe_sofa_go_vline_1_19dcd6f51c9a452cb3647ae432b20e0f_master.jpg"
                                 alt="product">
                        </div>
                        <div class="card_tilte">
                            <h4>Ghế Sofa góc hiện đại HOBRO</h4>
                        </div>

                        <p class="card_price-show">1.900.000đ</p>

                        <div class="card_price-discount">
                            <p class="card_price-through">2.400.000đ</p>
                            <b>-10%</b>
                        </div>


                        <div class="card_bottom">
                            <div class="card_vote">
                                <i class="fa-solid fa-star"></i>
                                <p class="magin-right">4.2</p>
                                <p>(
                                <p>187</p>)</p>

                            </div>
                            <div class="card_add-cart">
                                <i class="fa-solid fa-cart-arrow-down">

                                </i>

                            </div>

                        </div>

                    </div>
                    <div class="product_card" onclick="goToProDetail()">
                        <div class="card_image">
                            <img src="https://product.hstatic.net/200000065946/product/pro_mau_tu_nhien_noi_that_moho_ghe_sofa_go_vline_1_19dcd6f51c9a452cb3647ae432b20e0f_master.jpg"
                                 alt="product">
                        </div>
                        <div class="card_tilte">
                            <h4>Ghế Sofa góc hiện đại HOBRO</h4>
                        </div>

                        <p class="card_price-show">1.900.000đ</p>

                        <div class="card_price-discount">
                            <p class="card_price-through">2.400.000đ</p>
                            <b>-10%</b>
                        </div>


                        <div class="card_bottom">
                            <div class="card_vote">
                                <i class="fa-solid fa-star"></i>
                                <p class="magin-right">4.2</p>
                                <p>(
                                <p>187</p>)</p>

                            </div>
                            <div class="card_add-cart">
                                <i class="fa-solid fa-cart-arrow-down">

                                </i>

                            </div>

                        </div>

                    </div>
                    <div class="product_card" onclick="goToProDetail()">
                        <div class="card_image">
                            <img src="https://product.hstatic.net/200000065946/product/pro_mau_tu_nhien_noi_that_moho_ghe_sofa_go_vline_1_19dcd6f51c9a452cb3647ae432b20e0f_master.jpg"
                                 alt="product">
                        </div>
                        <div class="card_tilte">
                            <h4>Ghế Sofa góc hiện đại HOBRO</h4>
                        </div>

                        <p class="card_price-show">1.900.000đ</p>

                        <div class="card_price-discount">
                            <p class="card_price-through">2.400.000đ</p>
                            <b>-10%</b>
                        </div>


                        <div class="card_bottom">
                            <div class="card_vote">
                                <i class="fa-solid fa-star"></i>
                                <p class="magin-right">4.2</p>
                                <p>(
                                <p>187</p>)</p>

                            </div>
                            <div class="card_add-cart">
                                <i class="fa-solid fa-cart-arrow-down">

                                </i>

                            </div>

                        </div>

                    </div>
                    <div class="product_card" onclick="goToProDetail()">
                        <div class="card_image">
                            <img src="https://product.hstatic.net/200000065946/product/pro_mau_tu_nhien_noi_that_moho_ghe_sofa_go_vline_1_19dcd6f51c9a452cb3647ae432b20e0f_master.jpg"
                                 alt="product">
                        </div>
                        <div class="card_tilte">
                            <h4>Ghế Sofa góc hiện đại HOBRO</h4>
                        </div>

                        <p class="card_price-show">1.900.000đ</p>

                        <div class="card_price-discount">
                            <p class="card_price-through">2.400.000đ</p>
                            <b>-10%</b>
                        </div>


                        <div class="card_bottom">
                            <div class="card_vote">
                                <i class="fa-solid fa-star"></i>
                                <p class="magin-right">4.2</p>
                                <p>(
                                <p>187</p>)</p>

                            </div>
                            <div class="card_add-cart">
                                <i class="fa-solid fa-cart-arrow-down">

                                </i>

                            </div>

                        </div>

                    </div>

                </div>
                <div class="view-more">
                    <a href="productDetail.html">Xem tất cả sản phẩm <i class="fa-solid fa-chevron-right"></i></a>
                </div>
            </div>
            <!-- blog new  -->
            <div class="news-section">
                <div class="news-header">
                    <h2>Bài tin</h2>

                </div>

                <div class="news-cards">
                    <a class="news-card" href="article.html">
                        <img src="https://i1-vnexpress.vnecdn.net/2024/11/13/z6027309623229-89967ba825da89e0e968b735ff875218-1731487237.jpg?w=500&h=300&q=100&dpr=1&fit=crop&s=vJZRx86-UU9Sk-ll5iF-tA"
                             alt="Promo 1">
                        <p>Những Xu Hướng Thiết Kế Nội Thất Đáng Chú Ý Năm 2025</p>
                    </a>
                    <a class="news-card" href="article.html">
                        <img src="https://theme.hstatic.net/200000796751/1001266995/14/homebanner_1_img.jpg?v=52"
                             alt="Promo 2">
                        <p>Ngủ ngon say giấc cùng BAYA cùng chương trình khuyến mại đầu năm 2025</p>
                    </a>

                    <a class="news-card" href="article.html">
                        <img src="https://i1-vnexpress.vnecdn.net/2024/11/13/z6027309623229-89967ba825da89e0e968b735ff875218-1731487237.jpg?w=500&h=300&q=100&dpr=1&fit=crop&s=vJZRx86-UU9Sk-ll5iF-tA"
                             alt="Promo 1">
                        <p>Những Xu Hướng Thiết Kế Nội Thất Đáng Chú Ý Năm 2025</p>
                    </a>
                    <a class="news-card" href="article.html">
                        <img src="https://theme.hstatic.net/200000796751/1001266995/14/homebanner_1_img.jpg?v=52"
                             alt="Promo 2">
                        <p>Ngủ ngon say giấc cùng BAYA cùng chương trình khuyến mại đầu năm 2025</p>
                    </a>


                </div>

                <div class="view-more">
                    <a href="news.html">Xem thêm bài tin <i class="fa-solid fa-chevron-right"></i></a>
                </div>
            </div>


        </div>
    </div>
    <!-- footer  -->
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

                    <li>Thương hiệu nội thất và trang trí hàng đầu Việt Nam, góp phần xây dựng thêm nhiều tổ ấm mỗi
                        ngày.
                    </li>
                    <li><i class="fa-solid fa-location-dot"></i> Tầng 08, Tòa nhà Pearl Plaza, Số 561A
                        Điện Biên
                        Phủ,
                        Phường 25, Quận Bình Thạnh, Thành phố Hồ
                        Chí Minh
                    </li>
                    <li><i class="fa-solid fa-phone"></i> 1900 63 64 76</li>
                    <li><i class="fa-solid fa-envelope"></i> webshop@baya.vn</li>
                </ul>
            </div>
            <div class="footer-column">
                <h3>VỀ BAYA</h3>
                <ul>
                    <li><a href="introduce.html"><i class="fa-solid fa-circle icon-small"></i>Giới thiệu</a></li>
                    <li><a href="contact.html"><i class="fa-solid fa-circle icon-small"></i>Liên hệ</a></li>
                    <li><a href="news.html"><i class="fa-solid fa-circle icon-small"></i>Blog</a></li>
                    <li><a href="#"><i class="fa-solid fa-circle icon-small"></i>Hệ thống cửa hàng</a></li>
                </ul>
            </div>
            <div class="footer-column">
                <h3>HỖ TRỢ KHÁCH HÀNG</h3>
                <ul>
                    <li><a href="#"><i class="fa-solid fa-circle icon-small"></i>Câu hỏi thường gặp</a></li>
                    <li><a href="#"><i class="fa-solid fa-circle icon-small"></i>Hướng dẫn đặt hàng</a></li>
                    <li><a href="#"><i class="fa-solid fa-circle icon-small"></i>Mua hàng trả góp</a></li>
                    <li><a href="#"><i class="fa-solid fa-circle icon-small"></i>Hướng dẫn thanh toán VNPAY-QR</a>
                    </li>
                </ul>
            </div>
            <div class="footer-column">
                <h3>CÁC THÔNG TIN KHÁC</h3>
                <ul>
                    <li><a href="#"><i class="fa-solid fa-circle icon-small "></i>Tin mới nhất</a></li>


                </ul>
            </div>
        </div>
        <div class="footer-bottom">
            <p>Copyright © 2024 Baya. Powered by Nhóm 1</p>
        </div>
    </div>
    <div class="back_to-top " onclick="back_to_top()">
        <i class="fa-solid fa-angle-right"></i>
    </div>
    <div class="modal" id="modal">
        <div class="modal_overlay" onclick="closeCategory()">

        </div>
        <div class="modal_body-category">
            <div class="top_menu">
                <ul>
                    <li>
                        <div class="menu_category" data-category="phong-lam-viec">
                            <p>Phòng làm việc</p>
                            <i class="fa-solid fa-chevron-right"></i>
                        </div>
                    </li>
                    <li>
                        <div class="menu_category" data-category="phong-khach">
                            <p>Phòng khách</p>
                            <i class="fa-solid fa-chevron-right"></i>
                        </div>
                    </li>
                    <li>
                        <div class="menu_category" data-category="phong-ngu">
                            <p>Phòng ngủ</p>
                            <i class="fa-solid fa-chevron-right"></i>
                        </div>
                    </li>
                    <li>
                        <div class="menu_category" data-category="tu-bep">
                            <p>Tủ bếp</p>
                            <i class="fa-solid fa-chevron-right"></i>
                        </div>
                    </li>
                    <li>
                        <div class="menu_category" data-category="phong-an">
                            <p>Phòng ăn</p>
                            <i class="fa-solid fa-chevron-right"></i>
                        </div>
                    </li>

                </ul>
            </div>

            <div class="sub_category_wrapper">
                <div class="category_list" id="phong-lam-viec">
                    <a class="category-item" href="productSearch.html">

                        <img src="https://product.hstatic.net/200000065946/product/pro_nau_noi_that_moho_ghe_bdc5094c1d0a4520b209c54ea88e10ba_master.jpg"
                             alt="img">
                        <p>Bàn làm việc</p>

                    </a>
                    <a class="category-item" href="productSearch.html">

                        <img src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQG-buIdH3shs3NaAiqPwff0BSvhRDRVGKfaA&s"
                             alt="img">
                        <p>Ghế văn phòng</p>

                    </a>
                    <a class="category-item" href="productSearch.html">

                        <img src="https://product.hstatic.net/200000065946/product/pro_nau_noi_that_moho_ghe_bdc5094c1d0a4520b209c54ea88e10ba_master.jpg"
                             alt="img">
                        <p>Tủ-kệ</p>

                    </a>


                </div>
                <div class="category_list" id="phong-khach">
                    <a class="category-item" href="productSearch.html">

                        <img src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQG-buIdH3shs3NaAiqPwff0BSvhRDRVGKfaA&s"
                             alt="img">
                        <p>Ghế Sofa</p>

                    </a>
                    <a class="category-item" href="productSearch.html">

                        <img src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQG-buIdH3shs3NaAiqPwff0BSvhRDRVGKfaA&s"
                             alt="img">
                        <p>Bàn </p>

                    </a>
                </div>
                <div class="category_list" id="phong-ngu">

                </div>
                <div class="category_list" id="tu-bep">

                </div>
                <div class="category_list" id="phong-an">

                </div>
            </div>
        </div>
    </div>

    <!-- end footer  -->

</div>
<script>

    function back_to_top() {
        window.scroll(0, 0);
    }

    function closeSlider() {
        var close = document.getElementById('block_top');
        close.style.display = "none";
    }
</script>
<script src="./main.js"></script>
<script src="./assets/js/sliderBanner.js"></script>


<script src="./assets/js/modal.js"></script>
<script>
    function goToProDetail() {
        var url = "productDetail.html";
        window.location.href = url;
    }
</script>
</body>


</html>