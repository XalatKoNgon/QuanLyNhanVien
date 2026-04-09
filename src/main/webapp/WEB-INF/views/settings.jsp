<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head><title>Cài đặt tài khoản</title></head>
<body>
<jsp:include page="menu.jsp" />

<div style="width: 400px; margin: 0 auto; padding: 20px; border: 1px solid #ccc;">
    <h2>⚙️ Cài Đặt Tài Khoản</h2>

    <p>Xin chào: <b>${sessionScope.currentUser.ten}</b></p>
    <p>Vai trò: <span style="color: red; font-weight: bold;">${sessionScope.currentUser.role}</span></p>
    <hr>

    <h3>Đổi Mật Khẩu</h3>
    <p style="color: green;">${msg}</p>

    <form action="${sessionScope.currentUser.role == 'ADMIN' ? 'admin' : 'staff'}" method="post">
        <input type="hidden" name="action" value="change_pass">
        Mật khẩu mới: <input type="password" name="newPass" required><br><br>
        <button type="submit">Lưu thay đổi</button>
    </form>
</div>
</body>
</html>