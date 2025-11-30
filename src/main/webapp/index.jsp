<%@ page contentType="text/html; charset=UTF-8" %>
<%
    jakarta.servlet.http.HttpSession sess = request.getSession(false);
    if (sess == null || sess.getAttribute("isLogin") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<html>
<head>
    <title>Mart Mini 24h</title>
    <style>
        body {
            background: url("https://akikoi.vn/wp-content/uploads/2025/10/hinh-nen-dep-780x450.jpg") 
                        no-repeat center center fixed;
            background-size: cover;
            font-family: Arial, sans-serif;
            color: white;
            text-align: center;
            margin: 0;
            padding: 0;
        }

        .box {
            background: rgba(0,0,0,0.55);
            padding: 30px;
            margin: 120px auto;
            width: 420px;
            border-radius: 14px;
            box-shadow: 0 0 15px rgba(0,0,0,0.4);
        }

        h1 {
            margin-bottom: 10px;
        }

        a {
            display: inline-block;
            padding: 12px 25px;
            background: #00ccff;
            color: black;
            text-decoration: none;
            border-radius: 8px;
            font-weight: bold;
            font-size: 16px;
            margin-top: 10px;
        }

        a:hover {
            background: #0088cc;
        }

        .logout {
            margin-top: 15px;
            display: inline-block;
            color: #ff4444;
            font-weight: bold;
            text-decoration: none;
        }

        .logout:hover {
            text-decoration: underline;
        }

    </style>
</head>
<body>

<div class="box">
    <h1>Mart Mini 24h</h1>
    <h3>Chào mừng Admin!</h3>

    <a href="sanpham">Quản lý sản phẩm</a>

    <br>
    <a href="logout" class="logout">Đăng xuất</a>
</div>

</body>
</html>
