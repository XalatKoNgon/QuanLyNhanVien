import java.util.ArrayList;
import java.util.List;

public class Repository {
    public final static List<QLNhanVien> list=new ArrayList<>();
    static {
        list.add(new QLNhanVien(1, "Sếp Tổng (Admin)", "KT", 50000000, "admin", "123", "ADMIN"));
        list.add(new QLNhanVien(2, "Nguyễn Văn A", "IT", 10000000, "user1", "123", "STAFF"));
        list.add(new QLNhanVien(3, "Trần Thị B", "HR", 12000000, "user2", "123", "STAFF"));
}
    public static QLNhanVien checkLogin(String user, String pass) {
        for (QLNhanVien nv : list) {
            if (nv.getUsername().equals(user) && nv.getPassword().equals(pass)) {
                return nv; // Trả về thông tin người đăng nhập đúng
            }
        }
        return null; // Sai tài khoản hoặc mật khẩu
    }
    public static void add(String ten, String phong, double luong, String user, String pass, String role) {
        int newId = list.size() + 1;
        // Xóa tham số bonus trong constructor nếu có, hoặc dùng constructor cũ
        QLNhanVien nv = new QLNhanVien(newId, ten, phong, luong, user, pass, role);
        list.add(nv);
    }
    public static void changePassword(int id, String newPass) {
        QLNhanVien nv = findById(id);
        if (nv != null) nv.setPassword(newPass);
    }
    public static void delete(int id) {
        // Dùng hàm removeIf của Java 8: Xóa nếu ID trùng
        list.removeIf(nv -> nv.getId() == id);
    }

    // 2. Hàm TÌM KIẾM theo tên (Gần đúng)
    public static List<QLNhanVien> search(String keyword) {
        List<QLNhanVien> result = new ArrayList<>();
        for (QLNhanVien nv : list) {
            // Chuyển về chữ thường để tìm không phân biệt hoa thường
            if (nv.getTen().toLowerCase().contains(keyword.toLowerCase())) {
                result.add(nv);
            }
        }
        return result;
    }

    // 3. Hàm CẬP NHẬT thông tin
    public static void update(int id, String ten, String phong, double luong) {
        QLNhanVien nv = findById(id);
        if (nv != null) {
            nv.setTen(ten);
            nv.setPhongBan(phong);
            nv.setLuong(luong);
        }
    }
    // Hàm tìm nhân viên để chấm công
    public static QLNhanVien findById(int id) {
        for (QLNhanVien e : list) {
            if (e.getId() == id) return e;
        }
        return null;
    }
    public static List<QLNhanVien> filterByPhongBan(String phongBan) {
        List<QLNhanVien> ketQua = new ArrayList<>();
        for (QLNhanVien nv : list) {
            // Nếu phòng ban trùng khớp thì thêm vào kết quả
            if (nv.getPhongBan().equals(phongBan)) {
                ketQua.add(nv);
            }
        }
        return ketQua;
    }
    public static List<CongViec> listCongViec = new ArrayList<>();

    // 2. Hàm Lấy danh sách việc của 1 nhân viên cụ thể
    public static List<CongViec> getTasksByEmpId(int empId) {
        List<CongViec> result = new ArrayList<>();
        for (CongViec cv : listCongViec) {
            if (cv.getMaNhanVien() == empId) {
                result.add(cv);
            }
        }
        return result;
    }

    // 3. Hàm Thêm việc
    public static void addTask(String ten, int empId) {
        int newId = listCongViec.size() + 1;
        listCongViec.add(new CongViec(newId, ten, empId));
    }

    // 4. Hàm Xóa việc
    public static void deleteTask(int taskId) {
        listCongViec.removeIf(cv -> cv.getId() == taskId);
    }

    // 5. Hàm Cập nhật trạng thái (VD: Chuyển sang Hoàn thành)
    public static void updateTaskStatus(int taskId, String status) {
        for (CongViec cv : listCongViec) {
            if (cv.getId() == taskId) {
                cv.setTrangThai(status);
                break;
            }
        }
    }
}
