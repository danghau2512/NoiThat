<%--
  Created by IntelliJ IDEA.
  User: ASUS
  Date: 05/02/25
  Time: 9:19 PM
  To change this template use File | Settings | File Templates.
--%>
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
    <script rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/js/fontawesome.min.js"></script>
    <script src="https://kit.fontawesome.com/68512d5542.js" crossorigin="anonymous"></script>

    <link rel="stylesheet" href="assets/css/layout/styleAdmin.css">
    <link rel="stylesheet" href="assets/css/pages/stockReceiptAdmin.css">
    <link href="https://cdn.datatables.net/2.2.1/css/dataTables.bootstrap5.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css">

    <title>Xuất kho</title>

</head>
<body>
<div class="wrapper">

    <jsp:include page="SharedViews/SideBarAdmin.jsp" />


    <div class="container">
        <h2 id="titleReport"> Báo cáo</h2>

        <div class="toolbar">
            <button type="button"
                    data-bs-toggle="modal" data-bs-target="#xuatKhoModal">📥 Xuất kho</button>
        </div>

        <div class="filters" action="report" method="get">


            <input type="date" name="date" id="min-date" value=""/>


            <input type="date" name="date" id="max-date" value=""/>

        </div>

        <table id="issue_table">
            <thead>
            <tr>
                <th style="width: 10%;">Mã phiếu</th>
                <th style="width: 10%;">Loại phiếu</th>
                <th style="width: 10%">Ngày tạo</th>
                <th style="width: 60%;">Mô tả</th>
                <th style="width: 10%;">Chức năng</th>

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

<div class="modal fade" id="xuatKhoModal" tabindex="-1" role="dialog" aria-labelledby="xuatKhoModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-lg" role="document">
        <div class="modal-content">

            <div class="modal-header">
                <h5 class="modal-title" id="xuatKhoModalLabel">Phiếu Xuất kho</h5>
                <button type="button" class="close" data-bs-dismiss="modal" aria-label="Đóng">
                    <span aria-hidden="true">&times;</span>
                </button>
            </div>

            <div class="modal-body">
                <jsp:include page="import_issue_detail_admin.jsp" />
            </div>

        </div>
    </div>
</div>

<div class="modal fade" id="xuatKhoChiTietModal" tabindex="-1" role="dialog" aria-labelledby="xuatKhoChiTietModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-lg" role="document">
        <div class="modal-content">

            <div class="modal-header">
                <h5 class="modal-title" id="xuatKhoChitietModalLabel">Phiếu xuất kho</h5>
                <button type="button" class="close" data-bs-dismiss="modal" aria-label="Đóng">
                    <span aria-hidden="true">&times;</span>
                </button>
            </div>

            <div class="modal-body" id="receipt-detail-container">
                <jsp:include page="stock_detail.jsp" />

            </div>

        </div>
    </div>
</div>



<script src="https://code.jquery.com/jquery-3.7.1.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/twitter-bootstrap/5.3.0/js/bootstrap.bundle.min.js"></script>
<script src="https://cdn.datatables.net/2.2.1/js/dataTables.js"></script>
<script src="https://cdn.datatables.net/2.2.1/js/dataTables.bootstrap5.js"></script>



<script>

    let table;
    let fisrt = true;

    $(document).ready(function () {


        table = $('#issue_table').DataTable({
            "ajax": "load-issue-stock?action=all",
            "columns": [
                {"data": "id"},
                {"data": "issue_type"},
                {"data": "issue_date"},
                {"data": "note"},
                {
                    "data": null,
                    "render": function (data, type, row, meta) {
                        return '<button class="btn btn-primary btn-sm view-btn" data-bs-toggle="modal" data-bs-target="#xuatKhoChiTietModal" data-id="' + row.id + '">\
                            <i class="fas fa-eye"></i> Xem\
                        </button>';
                    }
                }
            ]
        });

        $('#issue_table tbody').on('click', '.view-btn', function () {
            const id = $(this).data('id');
            loadIssue(id);
        });



    })



    function loadIssue(id) {
        fetch("load-issue-stock?action=detail&id=" + id, {
            method: "GET",
            headers: {
                "Content-Type": "application/json"
            }
        })
            .then(res => res.json())
            .then(data => {

                let issue = data.data;
                $('#title').text('Chi tiết phiếu kho ' + issue.id);
                $('#receipt-id').text(issue.id);
                $('#receipt-type').text(issue.issue_type);
                $('#receipt-date').text(issue.issue_date || 'N/A');
                $('#receipt-note').text(issue.note);

                let tbody = $('#receipt-detail-body');
                tbody.empty();

                issue.items.forEach(item => {
                    let row = '<tr>' +
                        '<td>' + item.productID + '</td>' +
                        '<td>' + item.quantity + '</td>' +
                        '<td>' + item.unit_price.toLocaleString() + 'đ</td>' +
                        '</tr>';
                    tbody.append(row);
                });
            });
    }


    $.fn.dataTable.ext.search.push(
        function (settings, data, dataIndex) {

            let min = $('#min-date').val();
            let max = $('#max-date').val();
            let dateCreate = data[2];

            if (dateCreate == null) return false;

            let date = new Date(dateCreate);
            let minDate = min ? new Date(min) : null;
            let maxDate = max ? new Date(max) : null;
            if(minDate == null || maxDate ==null) return true ;

            if ((date >= minDate) && (date <= maxDate)) return true;


            return false;
        }
    );

    $('#min-date, #max-date').on('change keyup', function () {
        table.draw();
    });
</script>
</body>
</html>

