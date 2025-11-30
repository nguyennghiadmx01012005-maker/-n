<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.mycompany.mavenproject3.model.SanPham" %>

<%
    List<SanPham> list = (List<SanPham>) request.getAttribute("listSP");
    int total = (list != null) ? list.size() : 0;
%>

<html>
<head>
    <title>Quản lý sản phẩm</title>

    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f6fb;
            margin: 0;
            padding: 0;
        }

        .header {
            background: white;
            width: 100%;
            padding: 15px 30px;
            position: sticky;
            top: 0;
            z-index: 10;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .header-left h2 { margin: 0; }

        .header-right {
            display: flex;
            align-items: center;
            gap: 15px;
            margin-right: 40px;
        }

        .search-box input {
            padding: 10px 15px;
            width: 220px;
            border: 1px solid #ccc;
            border-radius: 25px;
            outline: none;
        }

        .btn-home {
            padding: 8px 16px;
            border-radius: 20px;
            background: #28a745;
            color: #fff;
            text-decoration: none;
            font-size: 14px;
        }

        .btn-home:hover { background: #218838; }

        table {
            width: 95%;
            margin: 25px auto;
            border-collapse: separate;
            border-spacing: 0 8px;
        }

        th {
            background: #007bff;
            color: white;
            padding: 12px;
            border-radius: 6px 6px 0 0;
        }

        tr {
            background: white;
            border-radius: 8px;
            box-shadow: 0 2px 6px rgba(0,0,0,0.1);
        }

        td {
            padding: 12px;
            border-bottom: 1px solid #eee;
            text-align: center;
        }

        .btn-edit {
            background: #0d6efd;
            padding: 6px 12px;
            border-radius: 20px;
            text-decoration: none;
            color: #fff;
            font-size: 14px;
        }

        .btn-delete {
            background: #dc3545;
            padding: 6px 12px;
            border-radius: 20px;
            text-decoration: none;
            color: #fff;
            font-size: 14px;
        }

        .add-box {
            width: 420px;
            margin: 40px auto 50px;
            padding: 25px;
            background: white;
            border-radius: 12px;
            box-shadow: 0 3px 12px rgba(0,0,0,0.15);
        }

        .add-box input, .add-box textarea, .add-box select {
            width: 100%;
            padding: 12px;
            border-radius: 8px;
            border: 1px solid #ccc;
            margin: 8px 0;
        }

        .add-box button {
            width: 100%;
            padding: 12px;
            background: #ff9800;
            border-radius: 8px;
            border: none;
            color: white;
            font-size: 16px;
        }
    </style>

    <script>
        function searchSanPham() {
            let txt = document.getElementById("search").value.toLowerCase();
            let rows = document.querySelectorAll(".sp-row");

            rows.forEach(r => {
                r.style.display = r.innerText.toLowerCase().includes(txt) ? "" : "none";
            });
        }

        function filterLoaiFun() {
            let loai = document.getElementById("filterLoai").value.toLowerCase();
            let rows = document.querySelectorAll(".sp-row");

            rows.forEach(r => {
                let colLoai = r.querySelector(".col-loai").innerText.toLowerCase();

                if (loai === "" || colLoai === loai)
                    r.style.display = "";
                else
                    r.style.display = "none";
            });
        }
    </script>
</head>
<body>

<div class="header">

    <div class="header-left">
        <h2>Quản lý sản phẩm</h2>
        <div style="font-size:13px;color:#666;">Tổng số sản phẩm: <b><%= total %></b></div>
    </div>

    <div class="header-right">

        <div class="search-box">
            <input id="search" type="text"
                   placeholder="🔍 Tìm kiếm..."
                   onkeyup="searchSanPham()">
        </div>

        <select id="filterLoai" onchange="filterLoaiFun()"
                style="padding:10px;border-radius:20px;border:1px solid #ccc;">
            <option value="">Tất cả loại</option>
            <option value="Nước uống">Nước uống</option>
            <option value="Mì">Mì</option>
            <option value="Bánh kẹo">Bánh kẹo</option>
            <option value="Nhu yếu phẩm">Nhu yếu phẩm</option>
            <option value="Đồ đông lạnh">Đồ đông lạnh</option>
            <option value="Khác">Khác</option>
        </select>

        <a href="index.jsp" class="btn-home">
            <span class="material-icons" style="font-size:18px;">home</span> Trang chủ
        </a>

    </div>

</div>

<table>
    <tr>
        <th>STT</th>
        <th>Tên</th>
        <th>Giá</th>
        <th>Số lượng</th>
        <th>Mô tả</th>
        <th>Loại</th>
        <th>Hành động</th>
    </tr>

    <%
        int stt = 1;
        for (SanPham sp : list) {
    %>
    <tr class="sp-row">
        <td><%= stt %></td>
        <td><%= sp.getTen() %></td>
        <td><%= sp.getGia() %></td>
        <td><%= sp.getSoluong() %></td>
        <td><%= sp.getMota() %></td>

        <td class="col-loai"><%= sp.getLoai() %></td>

        <td>
            <a class="btn-edit" href="sanpham?action=edit&id=<%= sp.getId() %>">Sửa</a>
            <a class="btn-delete" href="sanpham?action=delete&id=<%= sp.getId() %>"
               onclick="return confirm('Bạn có chắc muốn xóa sản phẩm này?');">Xóa</a>
        </td>
    </tr>

    <% stt++; } %>
</table>

<div class="add-box">
    <h3>➕ Thêm sản phẩm</h3>

    <form action="sanpham" method="post">

        <input type="text" name="ten" placeholder="Tên sản phẩm" required>
        <input type="number" name="gia" placeholder="Giá sản phẩm" required>
        <input type="number" name="soluong" placeholder="Số lượng" required>
        <textarea name="mota" placeholder="Mô tả sản phẩm" required></textarea>

        <select name="loai" required>
            <option value="Nước uống">Nước uống</option>
            <option value="Mì">Mì</option>
            <option value="Bánh kẹo">Bánh kẹo</option>
            <option value="Nhu yếu phẩm">Nhu yếu phẩm</option>
            <option value="Đồ đông lạnh">Đồ đông lạnh</option>
            <option value="Khác">Khác</option>
        </select>

        <button type="submit">Thêm sản phẩm</button>
    </form>
</div>

</body>
</html>
