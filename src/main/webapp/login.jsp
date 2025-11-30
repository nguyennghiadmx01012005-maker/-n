<%@ page contentType="text/html; charset=UTF-8" %>
<html>
<head>
    <title>Đăng nhập - Mart Mini 24h</title>

    <style>
        body {
            background: url("https://cdn2.fptshop.com.vn/unsafe/1920x0/filters:format(webp):quality(75)/hinh_nen_ipad_dep_0_305a5b4a24.jpg")
            no-repeat center center fixed;
            background-size: cover;
            font-family: Arial;
        }

        .login-box {
            width: 420px;
            padding: 35px;
            margin: 120px auto;

            background: rgba(255,255,255,0.25);
            backdrop-filter: blur(12px);

            border-radius: 18px;
            border: 1px solid rgba(255,255,255,0.4);
            box-shadow: 0 8px 25px rgba(0,0,0,0.25);
        }

        h2 {
            text-align: center;
            font-size: 26px;
            font-weight: bold;
            margin-bottom: 20px;
            color: #fff;
        }

        label {
            font-weight: bold;
            color: #fff;
        }

        input[type=text], input[type=password] {
            width: 100%;
            padding: 12px;
            margin: 10px 0 18px 0;
            border-radius: 8px;
            border: 1px solid #fff;
            background: rgba(255,255,255,0.45);
            font-size: 15px;
        }

        button {
            width: 100%;
            padding: 12px;
            background: linear-gradient(45deg, #ff9900, #ff5500);
            color: white;
            font-size: 16px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-weight: bold;
            box-shadow: 0 4px 10px rgba(0,0,0,0.3);
        }

        button:hover {
            background: linear-gradient(45deg, #ff8800, #ff3300);
        }

        .error {
            color: #ffdddd;
            text-align: center;
            margin-bottom: 10px;
            font-weight: bold;
        }
    </style>

</head>
<body>

<div class="login-box">
    <h2>Đăng nhập</h2>

    <% if (request.getAttribute("error") != null) { %>
        <p class="error"><%= request.getAttribute("error") %></p>
    <% } %>

    <form method="post" action="login">
        <label>Tài khoản:</label>
        <input type="text" name="username" required>

        <label>Mật khẩu:</label>
        <input type="password" name="password" required>

        <button type="submit">Đăng nhập</button>
    </form>
</div>

</body>
</html>
