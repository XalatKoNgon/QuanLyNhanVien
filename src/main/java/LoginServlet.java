
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    // GET: Dùng để hiện trang Login hoặc Xử lý Logout sssss
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");

        if ("logout".equals(action)) {
            // Xử lý Đăng xuất
            HttpSession session = req.getSession(false);
            if (session != null) {
                session.invalidate(); // Hủy session
            }
            // Quay lại trang login
            resp.sendRedirect("login");
        } else {
            // Mặc định: Mở trang Login (nằm trong WEB-INF)
            req.getRequestDispatcher("WEB-INF/views/login.jsp").forward(req, resp);
        }
    }

    // POST: Dùng để Xử lý khi bấm nút "Đăng nhập"
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String u = req.getParameter("username");
        String p = req.getParameter("password");

        QLNhanVien user = Repository.checkLogin(u, p);

        if (user != null) {
            // 1. Đăng nhập đúng -> Lưu vào Session
            HttpSession session = req.getSession();
            session.setAttribute("currentUser", user);

            // 2. PHÂN QUYỀN & ĐIỀU HƯỚNG (ĐÂY LÀ PHẦN QUAN TRỌNG BẠN THIẾU)
            if ("ADMIN".equals(user.getRole())) {
                // Nếu là Sếp -> Vào trang quản trị
                resp.sendRedirect("admin?action=dashboard");
            }
            else {
                // Nếu là Nhân viên -> Tự động chấm công & Vào trang cá nhân
                boolean isSuccess = user.checkIn();

                if (isSuccess) {
                    session.setAttribute("msgCheckin", "✅ Xin chào! Hệ thống đã tự động chấm công cho bạn.");
                } else {
                    session.setAttribute("msgCheckin", "⚠️ Bạn đã chấm công hôm nay rồi.");
                }

                // Chuyển hướng sang StaffServlet
                resp.sendRedirect("staff?action=my_profile");
            }

        } else {
            // 3. Đăng nhập sai -> Báo lỗi
            req.setAttribute("message", "❌ Sai tài khoản hoặc mật khẩu!");
            req.getRequestDispatcher("WEB-INF/views/login.jsp").forward(req, resp);
        }
    }
}