package com.mycompany.mavenproject3.controller;

import com.mycompany.mavenproject3.dao.SanPhamDAO;
import com.mycompany.mavenproject3.model.SanPham;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/sanpham")
public class SanPhamServlet extends HttpServlet {

    SanPhamDAO dao = new SanPhamDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getParameter("action");

        if ("delete".equals(action)) {
            int id = Integer.parseInt(req.getParameter("id"));
            dao.delete(id);
            resp.sendRedirect("sanpham");
            return;
        }

        if ("edit".equals(action)) {
            int id = Integer.parseInt(req.getParameter("id"));
            SanPham sp = dao.getById(id);
            req.setAttribute("sp", sp);
            req.getRequestDispatcher("edit.jsp").forward(req, resp);
            return;
        }

        List<SanPham> list = dao.getAll();
        req.setAttribute("listSP", list);
        req.setAttribute("tongSP", list.size());

        req.getRequestDispatcher("sanpham.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");

        String action = req.getParameter("action");

        if ("update".equals(action)) {
            int id = Integer.parseInt(req.getParameter("id"));
            String ten = req.getParameter("ten");
            double gia = Double.parseDouble(req.getParameter("gia"));
            int soluong = Integer.parseInt(req.getParameter("soluong"));
            String mota = req.getParameter("mota");
            String loai = req.getParameter("loai");

            SanPham sp = new SanPham(id, ten, gia, soluong, mota, loai);
            dao.update(sp);

            resp.sendRedirect("sanpham");
            return;
        }

        String ten = req.getParameter("ten");
        double gia = Double.parseDouble(req.getParameter("gia"));
        int soluong = Integer.parseInt(req.getParameter("soluong"));
        String mota = req.getParameter("mota");
        String loai = req.getParameter("loai");

        SanPham sp = new SanPham(0, ten, gia, soluong, mota, loai);
        dao.add(sp);

        resp.sendRedirect("sanpham");
    }
}
