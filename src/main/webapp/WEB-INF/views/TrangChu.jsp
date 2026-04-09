<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Quản Lý Nhân Sự</title>
    <style>
        body { font-family: sans-serif; padding: 20px; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { border: 1px solid #ddd; padding: 8px; text-align: left; }
        th { background-color: #f2f2f2; }
        .btn { padding: 5px 10px; text-decoration: none; color: Green; border-radius: 3px;}
        .form-group { margin-bottom: 10px; background: #eee; padding: 15px; width: 50%; }
    </style>
</head>
<body>
<%
    String error = request.getParameter("error");
    if ("DaChamCongRoi".equals(error)) {
%>
<script>
    alert("⚠️ Nhân viên này hôm nay đã chấm công rồi! Không thể chấm thêm.");
</script>
<% } %>
<div style="margin: 20px 0;">
    <form action="nhan-vien" method="get">
        <div style="margin: 20px 0; background: #fff; padding: 15px; border-radius: 8px; box-shadow: 0 2px 5px rgba(0,0,0,0.1);">
            <form action="nhan-vien" method="get" style="display: flex; gap: 10px; align-items: center;">

                <b>Lọc theo phòng:</b>
                <select name="dept" onchange="this.form.submit()" style="padding: 8px;">
                    <option value="ALL">-- Tất cả phòng ban --</option>

                    <option value="IT" ${param.dept == 'IT' ? 'selected' : ''}>Công nghệ thông tin</option>
                    <option value="HR" ${param.dept == 'HR' ? 'selected' : ''}>Hành chính nhân sự</option>
                    <option value="KT" ${param.dept == 'KT' ? 'selected' : ''}>Kế toán</option>
                </select>

                <span style="margin-left: 20px;">|</span>
                <input type="text" name="keyword" placeholder="🔍 Nhập tên nhân viên..." value="${param.keyword}" style="padding: 8px;">
                <button type="submit" class="btn" >Tìm kiếm</button>

                <a href="nhan-vien" style="text-decoration: none; color: #555;">Mặc định</a>
            </form>
        </div>
    </form>
</div>

<h2> Quản Lý Nhân Sự</h2>
<style>
    .dashboard-container {
        display: flex;
        gap: 20px;
        margin-bottom: 30px;
    }
    .card {
        flex: 1;
        padding: 20px;
        border-radius: 8px;
        color: white;
        box-shadow: 0 4px 6px rgba(0,0,0,0.1);
        text-align: center;
    }
    .card h3 { margin: 0; font-size: 14px; opacity: 0.8; }
    .card p { margin: 10px 0 0; font-size: 24px; font-weight: bold; }

    .bg-blue { background: linear-gradient(45deg, #4099ff, #73b4ff); }
    .bg-green { background: linear-gradient(45deg, #2ed8b6, #59e0c5); }
    .bg-orange { background: linear-gradient(45deg, #FFB64D, #ffcb80); }
</style>

<div class="dashboard-container">
    <div class="card bg-blue">
        <h3>👥 QUẢN LÝ NHÂN SỰ</h3>
        <p>${totalEmp} nhân viên</p>
    </div>

    <div class="card bg-green">
        <h3>📊 TIẾN ĐỘ CÔNG VIỆC</h3>
        <p>${totalWorkDays} công</p>
    </div>

    <div class="card bg-orange">
        <h3>💰 QUỸ LƯƠNG THÁNG</h3>
        <p>${totalPayable} $</p>
    </div>
</div>

<div class="form-group">
    <h3>Thêm Nhân Viên Mới</h3>
    <form action="nhan-vien" method="post">
        Họ tên: <input type="text" name="name" required> <br><br>
        Phòng ban:
        <select name="dept">
            <option value="IT">Công nghệ thông tin</option>
            <option value="HR">Hành chính</option>
            <option value="KT">Kế toán</option>
        </select> <br><br>
        Lương cơ bản: <input type="number" name="salary" value="1000"> <br><br>
        <button type="submit">Lưu nhân viên</button>
    </form>
</div>

<hr>

<h3>Danh Sách Nhân Viên</h3>

<table>
    <tr>
        <th>ID</th>
        <th>Họ Tên</th>
        <th>Phòng Ban</th>
        <th>Lương CB</th>
        <th>Ngày Công</th>

        <th>Lương bổng</th>

        <th>Hành Động</th>
    </tr>

    <c:forEach var="nv" items="${danhSachNV}">
        <tr>
            <td>${nv.id}</td>
            <td>${nv.ten}</td>
            <td>${nv.phongBan}</td>
            <td>${nv.luong}</td>
            <td style="font-weight: bold; color: blue;">${nv.ngayLam}</td>

            <td style="font-weight: bold; color: red;">
                    ${nv.thucLinh} $
            </td>

            <td>
                <a href="nhan-vien?action=checkin&id=${nv.id}" class="btn">Chấm công</a>

                <a href="nhan-vien?action=edit&id=${nv.id}" style="color: orange; text-decoration: none; margin-left: 5px;"> Sửa</a>

                <a href="nhan-vien?action=delete&id=${nv.id}"
                   onclick="return confirm('Bạn chắc chắn muốn xóa ${nv.ten}?');"
                   style="color: red; text-decoration: none; margin-left: 5px;">Xóa</a>
            </td>
        </tr>
    </c:forEach>
</table>

</body>
</html>