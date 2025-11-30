package com.mycompany.mavenproject3.dao;

import com.mycompany.mavenproject3.model.SanPham;
import com.mycompany.mavenproject3.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class SanPhamDAO {

    Connection conn = DBConnection.getConnection();

    public List<SanPham> getAll() {
        List<SanPham> list = new ArrayList<>();
        String sql = "SELECT * FROM sanpham ORDER BY id ASC";

        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                SanPham sp = new SanPham(
                        rs.getInt("id"),
                        rs.getString("ten"),
                        rs.getDouble("gia"),
                        rs.getInt("soluong"),
                        rs.getString("mota"),
                        rs.getString("loai")
                );
                list.add(sp);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    public SanPham getById(int id) {
        String sql = "SELECT * FROM sanpham WHERE id=?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return new SanPham(
                        rs.getInt("id"),
                        rs.getString("ten"),
                        rs.getDouble("gia"),
                        rs.getInt("soluong"),
                        rs.getString("mota"),
                        rs.getString("loai")
                );
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public void add(SanPham sp) {
        String sql = "INSERT INTO sanpham(ten, gia, soluong, mota, loai) VALUES (?, ?, ?, ?, ?)";

        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, sp.getTen());
            ps.setDouble(2, sp.getGia());
            ps.setInt(3, sp.getSoluong());
            ps.setString(4, sp.getMota());
            ps.setString(5, sp.getLoai());
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void update(SanPham sp) {
        String sql = "UPDATE sanpham SET ten=?, gia=?, soluong=?, mota=?, loai=? WHERE id=?";

        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, sp.getTen());
            ps.setDouble(2, sp.getGia());
            ps.setInt(3, sp.getSoluong());
            ps.setString(4, sp.getMota());
            ps.setString(5, sp.getLoai());
            ps.setInt(6, sp.getId());
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void delete(int id) {
        String sql = "DELETE FROM sanpham WHERE id=?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
