<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="com.mycompany.mavenproject3.model.SanPham" %>

<%
    SanPham sp = (SanPham) request.getAttribute("sp");
%>

<html>
<head>
    <title>Sửa sản phẩm</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #eef2f3;
            margin: 0;
            padding: 0;
        }

        .container {
            width: 450px;
            background: white;
            margin: 70px auto;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.15);
        }

        h2 {
            text-align: center;
            margin-bottom: 20px;
            color: #333;
        }

        label {
            font-weight: bold;
            display: block;
            margin-top: 10px;
        }

        input, textarea, select {
            width: 100%;
            padding: 10px;
            margin-top: 5px;
            border-radius: 6px;
            border: 1px solid #bbb;
            font-size: 15px;
        }

        textarea { 
            resize: none; 
            height: 70px;
        }

        button {
            width: 100%;
            padding: 12px;
            background: #007bff;
            border: none;
            color: white;
            border-radius: 6px;
            margin-top: 18px;
            font-size: 16px;
            cursor: pointer;
        }

        button:hover {
            background: #0056b3;
        }

        .back {
            display: inline-block;
            margin-bottom: 15px;
            text-decoration: none;
            font-weight: bold;
            color: #007bff;
        }

        .back:hover { color: #004a99; }
    </style>

</head>
<body>

<div class="container">

    <a href="sanpham" class="back">⬅ Quay lại danh sách</a>

    <h2>Sửa sản phẩm</h2>

    <form method="post" action="sanpham">
        <input type="hidden" name="action" value="update">
        <input type="hidden" name="id" value="<%= sp.getId() %>">

        <label>Tên sản phẩm</label>
        <input type="text" name="ten" value="<%= sp.getTen() %>" required>

        <label>Giá sản phẩm</label>
        <input type="number" name="gia" value="<%= sp.getGia() %>" required>

        <label>Số lượng</label>
        <input type="number" name="soluong" value="<%= sp.getSoluong() %>" required>

        <label>Mô tả sản phẩm</label>
        <textarea name="mota"><%= sp.getMota() %></textarea>
        
        <label>Loại sản phẩm</label>
        <select name="loai" required>

            <option value="Nước uống" <%= sp.getLoai().equals("Nước uống") ? "selected" : "" %>>Nước uống</option>
            <option value="Mì" <%= sp.getLoai().equals("Mì") ? "selected" : "" %>>Mì</option>
            <option value="Bánh kẹo" <%= sp.getLoai().equals("Bánh kẹo") ? "selected" : "" %>>Bánh kẹo</option>
            <option value="Nhu yếu phẩm" <%= sp.getLoai().equals("Nhu yếu phẩm") ? "selected" : "" %>>Nhu yếu phẩm</option>

            <!-- THÊM LOẠI MỚI -->
            <option value="Đồ đông lạnh" <%= sp.getLoai().equals("Đồ đông lạnh") ? "selected" : "" %>>Đồ đông lạnh</option>

            <option value="Khác" <%= sp.getLoai().equals("Khác") ? "selected" : "" %>>Khác</option>
        </select>

        <button type="submit">Cập nhật</button>
    </form>

</div>

</body>
</html>
