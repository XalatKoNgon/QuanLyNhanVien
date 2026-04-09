<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html>
<head>
    <title>Sửa Thông Tin Nhân Viên</title>
</head>
<body>
<jsp:include page="menu.jsp" />

<div class="page-wrapper">

<div style="width: 50%; margin: 20px auto; background: #f9f9f9; padding: 20px; border-radius: 8px; border: 1px solid #ddd;">
    <h3>✏️ Chỉnh Sửa Thông Tin: ${nv.ten}</h3>

    <form action="admin" method="post">
        <input type="hidden" name="action" value="update">

        <input type="hidden" name="id" value="${nv.id}">

        <label>Họ tên:</label><br>
        <input type="text" name="name" value="${nv.ten}" required style="width: 100%; padding: 8px; margin-bottom: 10px;"><br>

        <label>Phòng ban:</label><br>
        <select name="dept" style="width: 100%; padding: 8px; margin-bottom: 10px;">
            <option value="IT" ${nv.phongBan == 'IT' ? 'selected' : ''}>Công nghệ (IT)</option>
            <option value="HR" ${nv.phongBan == 'HR' ? 'selected' : ''}>Nhân sự (HR)</option>
            <option value="KT" ${nv.phongBan == 'KT' ? 'selected' : ''}>Kế toán (KT)</option>
        </select><br>

        <label>Lương cơ bản (VNĐ):</label><br>
        <input type="number" name="salary" value="${fn:substringBefore(nv.luong, '.')}" required style="width: 100%; padding: 8px; margin-bottom: 10px;">
        <br>

        <button type="submit" style="background: orange; color: white; padding: 10px 20px; border: none; cursor: pointer; font-weight: bold;">
            Lưu thay đổi
        </button>

        <a href="admin?action=list" style="margin-left: 10px; text-decoration: none; color: #555;">Hủy bỏ</a>
    </form>
</div></div>
</body>
</html>