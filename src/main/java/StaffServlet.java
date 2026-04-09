import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/staff")
public class StaffServlet extends HttpServlet {

    // Chỉ cần đăng nhập là được vào (Admin vào xem cũng được, hoặc chặn tùy bạn)
    private boolean checkLogin(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        if (req.getSession().getAttribute("currentUser") == null) {
            resp.sendRedirect("login");
            return false;
        }
        return true;
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        if (!checkLogin(req, resp)) return;

        String action = req.getParameter("action");
        // Lấy thông tin người đang đăng nhập
        QLNhanVien me = (QLNhanVien) req.getSession().getAttribute("currentUser");

        if (action == null || "my_profile".equals(action)) {
            // Load lại dữ liệu mới nhất
            QLNhanVien currentMe = Repository.findById(me.getId());
            List<CongViec> myTasks = Repository.getTasksByEmpId(me.getId());

            req.setAttribute("nv", currentMe);
            req.setAttribute("tasks", myTasks);
            req.getRequestDispatcher("WEB-INF/views/personal.jsp").forward(req, resp);
        }
        else if ("nghiphep".equals(action)) {
            QLNhanVien currentMe = Repository.findById(me.getId());
            currentMe.xinNghi();
            // QUAY VỀ TRANG CÁ NHÂN
            resp.sendRedirect("staff?action=my_profile");
        }
        else if ("phieuluong".equals(action)) {
            QLNhanVien currentMe = Repository.findById(me.getId());
            req.setAttribute("nv", currentMe);

            // Gọi file STAFF
            req.getRequestDispatcher("WEB-INF/views/payslip-staff.jsp").forward(req, resp);
        }
        else if ("update_task".equals(action)) {
            int tId = Integer.parseInt(req.getParameter("taskId"));
            Repository.updateTaskStatus(tId, "Hoàn thành");
            // QUAY VỀ TRANG CÁ NHÂN
            resp.sendRedirect("staff?action=my_profile");
        }
        else if ("settings".equals(action)) {
            req.getRequestDispatcher("WEB-INF/views/settings.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");

        // Kiểm tra đăng nhập
        if (!checkLogin(req, resp)) return;

        String action = req.getParameter("action");

        // --- XỬ LÝ ĐỔI MẬT KHẨU CHO NHÂN VIÊN ---
        if ("change_pass".equals(action)) {
            // 1. Lấy user hiện tại
            QLNhanVien currentUser = (QLNhanVien) req.getSession().getAttribute("currentUser");

            // 2. Lấy mật khẩu mới từ form
            String newPass = req.getParameter("newPass");

            if (currentUser != null) {
                // 3. Gọi Repository để cập nhật
                Repository.changePassword(currentUser.getId(), newPass);

                // 4. Thông báo thành công
                req.setAttribute("msg", "✅ Đổi mật khẩu thành công!");
            }

            // 5. Quay lại trang settings
            req.getRequestDispatcher("WEB-INF/views/settings.jsp").forward(req, resp);
        }
    }
}
