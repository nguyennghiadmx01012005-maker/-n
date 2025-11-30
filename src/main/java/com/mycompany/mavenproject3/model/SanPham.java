package com.mycompany.mavenproject3.model;

public class SanPham {
    private int id;
    private String ten;
    private double gia;
    private int soluong;
    private String mota;
    private String loai;

    public SanPham() {}

    public SanPham(int id, String ten, double gia, int soluong, String mota, String loai) {
        this.id = id;
        this.ten = ten;
        this.gia = gia;
        this.soluong = soluong;
        this.mota = mota;
        this.loai = loai;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getTen() { return ten; }
    public void setTen(String ten) { this.ten = ten; }

    public double getGia() { return gia; }
    public void setGia(double gia) { this.gia = gia; }

    public int getSoluong() { return soluong; }
    public void setSoluong(int soluong) { this.soluong = soluong; }

    public String getMota() { return mota; }
    public void setMota(String mota) { this.mota = mota; }

    public String getLoai() { return loai; }
    public void setLoai(String loai) { this.loai = loai; }
}
