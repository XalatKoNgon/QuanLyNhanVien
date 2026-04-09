import java.time.LocalDate;

public class QLNhanVien {
    private int id;
    private String ten;
    private String phongBan;
    private double luong;
    private int ngayLam;
    private LocalDate ngayChamCongGanNhat = null;
    private int soNgayNghi = 0;

    // --- 3 BIẾN MỚI CHO ĐĂNG NHẬP ---
    private String username;
    private String password;
    private String role;

    // Constructor mặc định
    public QLNhanVien() {
    }

    // --- 👇 ĐÂY LÀ CONSTRUCTOR BẠN ĐANG THIẾU (7 THAM SỐ) 👇 ---
    public QLNhanVien(int id, String ten, String phongBan, double luong, String username, String password, String role) {
        this.id = id;
        this.ten = ten;
        this.phongBan = phongBan;
        this.luong = luong;
        this.ngayLam = 0;      // Mặc định
        this.soNgayNghi = 0;   // Mặc định

        // Gán 3 biến mới
        this.username = username;
        this.password = password;
        this.role = role;
    }

    public QLNhanVien(int id, String ten, String phongBan, double luong) {
        this.id = id;
        this.ten = ten;
        this.phongBan = phongBan;
        this.luong = luong;
        this.ngayLam = 0;
        this.soNgayNghi = 0;

        // Tự động sinh tài khoản mặc định cho code cũ
        this.username = "user" + id; // Ví dụ: user4, user5...
        this.password = "123";       // Mật khẩu chung
        this.role = "STAFF";         // Quyền mặc định là Nhân viên
    }
    // -----------------------------------------------------------

    // Các hàm chức năng cũ giữ nguyên
    public boolean checkIn() {
        LocalDate homNay = LocalDate.now();
        if (this.ngayChamCongGanNhat != null && this.ngayChamCongGanNhat.equals(homNay)) {
            return false;
        }
        this.ngayLam++;
        this.ngayChamCongGanNhat = homNay;
        return true;
    }

    public void xinNghi() {
        this.soNgayNghi++;
    }

    public long getThucLinh() {
        // 1. Tính giá trị 1 ngày công (Mặc định tháng 26 ngày công)
        double giaTriMotNgay = luong / 26;

        // 2. Tính tiền công thực tế
        double tienCongThucTe = giaTriMotNgay * ngayLam;

        // 3. Cộng lương cứng và tiền công
        return (long) (luong + tienCongThucTe);
    }

    // --- Getter & Setter (Đã thêm cho User/Pass/Role) ---
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getTen() { return ten; }
    public void setTen(String ten) { this.ten = ten; }

    public String getPhongBan() { return phongBan; }
    public void setPhongBan(String phongBan) { this.phongBan = phongBan; }

    public double getLuong() { return luong; }
    public void setLuong(double luong) { this.luong = luong; }

    public int getNgayLam() { return ngayLam; }
    public void setNgayLam(int ngayLam) { this.ngayLam = ngayLam; }

    public int getSoNgayNghi() { return soNgayNghi; }
    public void setSoNgayNghi(int soNgayNghi) { this.soNgayNghi = soNgayNghi; }

    // Getter Setter mới
    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }

    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }

    public String getRole() { return role; }
    public void setRole(String role) { this.role = role; }
}