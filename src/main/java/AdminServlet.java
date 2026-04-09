import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/admin")
public class AdminServlet extends HttpServlet {

    // CHẶN: Chỉ ADMIN mới được vào Servlet này
    private boolean checkAdmin(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        QLNhanVien user = (QLNhanVien) req.getSession().getAttribute("currentUser");
        if (user == null || !"ADMIN".equals(user.getRole())) {
            resp.sendRedirect("login"); // Đá ra trang login
            return false;
        }
        return true;
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        if (!checkAdmin(req, resp)) return; // Kiểm tra quyền trước

        String action = req.getParameter("action");
        if (action == null) action = "dashboard";

        switch (action) {
            case "dashboard":
                // 1. XỬ LÝ LỌC PHÒNG BAN
                String deptFilter = req.getParameter("dept");
                List<QLNhanVien> listToProcess;

                // Nếu có chọn phòng và không phải ALL -> Lọc danh sách
                if (deptFilter != null && !deptFilter.isEmpty() && !"ALL".equals(deptFilter)) {
                    listToProcess = Repository.filterByPhongBan(deptFilter);
                } else {
                    // Mặc định lấy tất cả
                    listToProcess = Repository.list;
                }

                // 2. KHỞI TẠO CÁC BIẾN TỔNG
                int totalEmp = listToProcess.size(); // Tổng nhân viên theo danh sách đã lọc
                long totalWorkDays = 0;
                long totalPayable = 0;

                // Biến đếm cho biểu đồ tròn (Vẫn nên đếm toàn bộ công ty để thấy cơ cấu)
                int countIT = 0, countHR = 0, countKT = 0;
                // Lưu ý: Để biểu đồ tròn luôn đúng cơ cấu toàn công ty, ta duyệt list gốc
                for(QLNhanVien nv : Repository.list) {
                    if ("IT".equals(nv.getPhongBan())) countIT++;
                    else if ("HR".equals(nv.getPhongBan())) countHR++;
                    else if ("KT".equals(nv.getPhongBan())) countKT++;
                }

                // 3. TÍNH TOÁN DỮ LIỆU BIỂU ĐỒ CỘT (Dựa trên danh sách ĐÃ LỌC)
                StringBuilder namesBuilder = new StringBuilder();
                StringBuilder daysBuilder = new StringBuilder();
                StringBuilder salaryBuilder = new StringBuilder();

                for (int i = 0; i < listToProcess.size(); i++) {
                    QLNhanVien nv = listToProcess.get(i);

                    // Cộng dồn chỉ số
                    totalWorkDays += nv.getNgayLam();
                    totalPayable += nv.getThucLinh();

                    // Tạo chuỗi dữ liệu biểu đồ
                    namesBuilder.append("'").append(nv.getTen()).append("'");
                    daysBuilder.append(nv.getNgayLam());
                    salaryBuilder.append(nv.getThucLinh());

                    if (i < listToProcess.size() - 1) {
                        namesBuilder.append(",");
                        daysBuilder.append(",");
                        salaryBuilder.append(",");
                    }
                }

                // 4. TÍNH TOÁN CÔNG VIỆC (Cũng nên lọc theo nhân viên trong phòng đó)
                int taskDone = 0;
                int taskNew = 0;
                if (Repository.listCongViec != null) {
                    for (CongViec cv : Repository.listCongViec) {
                        // Kiểm tra xem công việc này có thuộc về nhân viên trong danh sách đang lọc không
                        boolean belongsToFilter = false;
                        for(QLNhanVien nv : listToProcess) {
                            if(nv.getId() == cv.getMaNhanVien()) {
                                belongsToFilter = true;
                                break;
                            }
                        }

                        if (belongsToFilter) {
                            if ("Hoàn thành".equals(cv.getTrangThai())) taskDone++;
                            else taskNew++;
                        }
                    }
                }

                // 5. GỬI DỮ LIỆU SANG JSP
                req.setAttribute("totalEmp", totalEmp);
                req.setAttribute("totalWorkDays", totalWorkDays);
                req.setAttribute("totalPayable", totalPayable);

                req.setAttribute("taskDone", taskDone);
                req.setAttribute("taskNew", taskNew);

                // Dữ liệu biểu đồ tròn (Toàn công ty)
                req.setAttribute("countIT", countIT);
                req.setAttribute("countHR", countHR);
                req.setAttribute("countKT", countKT);

                // Dữ liệu biểu đồ cột (Theo phòng ban đã lọc)
                req.setAttribute("chartNames", namesBuilder.toString());
                req.setAttribute("chartDays", daysBuilder.toString());
                req.setAttribute("chartSalaries", salaryBuilder.toString());

                // Gửi lại dept để giữ trạng thái select box
                req.setAttribute("currentDept", deptFilter);

                req.getRequestDispatcher("WEB-INF/views/dashboard.jsp").forward(req, resp);
                break;

            case "list":
                String keyword = req.getParameter("keyword");
                String dept = req.getParameter("dept");
                List<QLNhanVien> data;

                if (keyword != null && !keyword.isEmpty()) {
                    data = Repository.search(keyword);
                } else if (dept != null && !dept.equals("ALL")) {
                    data = Repository.filterByPhongBan(dept);
                } else {
                    data = Repository.list;
                }

                req.setAttribute("danhSachNV", data); // Gửi danh sách đã lọc
                req.setAttribute("allTasks", Repository.listCongViec);
                req.getRequestDispatcher("WEB-INF/views/list.jsp").forward(req, resp);
                break;
            case "edit":
                int idEdit = Integer.parseInt(req.getParameter("id"));
                QLNhanVien nvEdit = Repository.findById(idEdit);
                req.setAttribute("nv", nvEdit);
                req.getRequestDispatcher("WEB-INF/views/edit.jsp").forward(req, resp);
                break;

            // 👇👇 THÊM CASE CÀI ĐẶT (SETTINGS) 👇👇
            case "settings":
                req.getRequestDispatcher("WEB-INF/views/settings.jsp").forward(req, resp);
                break;

            case "add_view":
                req.getRequestDispatcher("WEB-INF/views/add.jsp").forward(req, resp);
                break;

            case "delete":
                int idDel = Integer.parseInt(req.getParameter("id"));
                Repository.delete(idDel);
                resp.sendRedirect("admin?action=list");
                break;

            case "view_tasks": // Admin xem để giao việc
                int empId = Integer.parseInt(req.getParameter("id"));
                QLNhanVien nv = Repository.findById(empId);
                List<CongViec> tasks = Repository.getTasksByEmpId(empId);
                req.setAttribute("nv", nv);
                req.setAttribute("tasks", tasks);
                req.getRequestDispatcher("WEB-INF/views/tasks.jsp").forward(req, resp);
                break;

            case "delete_task":
                int tId = Integer.parseInt(req.getParameter("taskId"));
                int eId = Integer.parseInt(req.getParameter("empId"));
                Repository.deleteTask(tId);
                resp.sendRedirect("admin?action=view_tasks&id=" + eId);
                break;

            case "checkin":
                int idCheck = Integer.parseInt(req.getParameter("id"));
                QLNhanVien nvCheck = Repository.findById(idCheck);

                if (nvCheck != null) {
                    boolean ketQua = nvCheck.checkIn();
                    // (Tùy chọn) Bạn có thể thêm thông báo nếu cần, nhưng cơ bản chỉ cần chấm là được
                }

                // Chấm xong thì load lại trang danh sách
                resp.sendRedirect("admin?action=list");
                break;

            case "phieuluong":
                int idLuong = Integer.parseInt(req.getParameter("id"));
                QLNhanVien nvLuong = Repository.findById(idLuong);
                req.setAttribute("nv", nvLuong);

                // Gọi file ADMIN
                req.getRequestDispatcher("WEB-INF/views/payslip-admin.jsp").forward(req, resp);
                break;
            case "update_task_status":
                int tIdUpdate = Integer.parseInt(req.getParameter("taskId"));
                int eIdUpdate = Integer.parseInt(req.getParameter("empId"));
                String status = req.getParameter("status"); // Lấy trạng thái (Hoàn thành / Mới tạo)

                // Gọi Repository để cập nhật
                Repository.updateTaskStatus(tIdUpdate, status);

                // Cập nhật xong thì quay lại trang danh sách việc của nhân viên đó
                resp.sendRedirect("admin?action=view_tasks&id=" + eIdUpdate);
                break;
        }

    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        if (!checkAdmin(req, resp)) return;

        String action = req.getParameter("action");

        if ("create".equals(action)) {
            // 1. Lấy thông tin cơ bản
            String name = req.getParameter("name");
            String dept = req.getParameter("dept");
            double salary = Double.parseDouble(req.getParameter("salary"));

            // 2. Lấy thông tin tài khoản (MỚI)
            String user = req.getParameter("username");
            String pass = req.getParameter("password");
            String role = req.getParameter("role");

            // 3. Gọi hàm add mới trong Repository
            Repository.add(name, dept, salary, user, pass, role);

            // 4. Quay về danh sách
            resp.sendRedirect("admin?action=list");
        }
        else if ("add_task".equals(action)) {
            String tenViec = req.getParameter("tenViec");
            int empId = Integer.parseInt(req.getParameter("empId"));
            Repository.addTask(tenViec, empId);
            resp.sendRedirect("admin?action=view_tasks&id=" + empId);
        }
        else if ("update".equals(action)) {
            int id = Integer.parseInt(req.getParameter("id"));
            String name = req.getParameter("name");
            String dept = req.getParameter("dept");
            double salary = Double.parseDouble(req.getParameter("salary"));

            // Gọi hàm update trong Repository
            Repository.update(id, name, dept, salary);

            resp.sendRedirect("admin?action=list");
        }

        // 👇👇 THÊM XỬ LÝ ĐỔI MẬT KHẨU ADMIN 👇👇
        else if ("change_pass".equals(action)) {
            QLNhanVien currentUser = (QLNhanVien) req.getSession().getAttribute("currentUser");
            String newPass = req.getParameter("newPass");

            if (currentUser != null) {
                Repository.changePassword(currentUser.getId(), newPass);
                req.setAttribute("msg", "Đổi mật khẩu thành công!");
            }
            req.getRequestDispatcher("WEB-INF/views/settings.jsp").forward(req, resp);
        }
    }
}