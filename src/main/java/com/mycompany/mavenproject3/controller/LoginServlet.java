package com.mycompany.mavenproject3.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.getRequestDispatcher("login.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String user = req.getParameter("username");
        String pass = req.getParameter("password");

        if (user.equals("admin") && pass.equals("123456")) {

            HttpSession session = req.getSession();
            session.setAttribute("isLogin", true);

            resp.sendRedirect("index.jsp");
        } else {
            req.setAttribute("error", "Sai thông tin đăng nhập!");
            req.getRequestDispatcher("login.jsp").forward(req, resp);
        }
    }
}
