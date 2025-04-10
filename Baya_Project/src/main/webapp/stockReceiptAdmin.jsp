<%--
  Created by IntelliJ IDEA.
  User: ASUS
  Date: 04/10/25
  Time: 2:36 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>

    <link href="https://cdn.lineicons.com/4.0/lineicons.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet"
          integrity="sha384-T3c6CoIi6uLrA9TneNEoa7RxnatzjcDSCmG1MXxSR1GAsXEV/Dwwykc2MPK8M2HN" crossorigin="anonymous">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/js/fontawesome.min.js">
    <script src="https://kit.fontawesome.com/68512d5542.js" crossorigin="anonymous"></script>

    <link rel="stylesheet" href="assets/css/layout/styleAdmin.css">
    <link rel="stylesheet" href="assets/css/pages/stockReceiptAdmin.css">

    <title>Báo cáo kho</title>

</head>
<body>
<div class="wrapper">

    <jsp:include page="SharedViews/SideBarAdmin.jsp" />


    <div class="container">
        <h2>📋 Báo cáo</h2>

        <div class="toolbar">
            <button onclick="">📥 Nhập kho</button>
        </div>

        <div class="filters" action="report" method="get">


            <input type="date" name="date" value=""/>


            <input type="date" name="date" value=""/>

            <button type="submit">Tìm kiếm</button>
        </div>

        <table>
            <thead>
            <tr>
                <th style="width: 5%;">STT</th>
                <th style="width: 10%;">Mã phiếu</th>
                <th style="width: 10%;">Loại phiếu</th>
                <th style="width: 15%">Ngày tạo</th>
                <th style="width: 75%;">Mô tả</th>
            </tr>
            </thead>
            <tbody>


            </tbody>
        </table>
    </div>



    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.6/dist/umd/popper.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <script src="../assets/js/scriptAdmin.js"></script>

</div>
</body>
</html>

