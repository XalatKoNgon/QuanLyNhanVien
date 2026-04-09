public class CongViec {
    private int id;
    private String tenViec;     // Tên công việc (VD: Code chức năng Login)
    private String trangThai;   // "Mới", "Đang làm", "Hoàn thành"
    private int maNhanVien;     // Quan trọng: Để biết việc này của ai

    public CongViec(int id, String tenViec, int maNhanVien) {
        this.id = id;
        this.tenViec = tenViec;
        this.maNhanVien = maNhanVien;
        this.trangThai = "Mới tạo"; // Mặc định
    }

    // Getter & Setter
    public int getId() { return id; }
    public String getTenViec() { return tenViec; }
    public String getTrangThai() { return trangThai; }
    public int getMaNhanVien() { return maNhanVien; }

    public void setTrangThai(String trangThai) { this.trangThai = trangThai; }
}

