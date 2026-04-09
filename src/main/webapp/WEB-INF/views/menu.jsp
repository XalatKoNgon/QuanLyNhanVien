<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<style>
    /* 1. QUAN TRỌNG: Reset body để Menu chạm viền màn hình */
    body {
        margin: 0 !important;
        padding: 0 !important;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background-color: #f4f6f9; /* Màu nền chung cho toàn web */
    }

    /* 2. Style Thanh Menu Tràn Viền */
    .nav-bar {
        background: linear-gradient(to right, #343a40, #212529); /* Màu đen xám sang trọng */
        width: 100%;
        height: 60px;
        display: flex;
        align-items: center;
        justify-content: space-between;
        padding: 0 30px; /* Khoảng cách lề trái phải nội dung menu */
        box-sizing: border-box; /* Đảm bảo padding không làm vỡ khung */
        box-shadow: 0 2px 10px rgba(0,0,0,0.15); /* Đổ bóng xuống dưới */

        /* Giữ menu dính chặt trên cùng khi cuộn chuột */
        position: sticky;
        top: 0;
        z-index: 1000;
    }

    /* Link bên trái */
    .left-menu { display: flex; gap: 25px; align-items: center; }
    .left-menu a {
        color: #e9ecef;
        text-decoration: none;
        font-weight: 500;
        font-size: 15px;
        padding: 8px 0;
        position: relative;
        transition: 0.3s;
    }
    /* Hiệu ứng gạch chân khi di chuột */
    .left-menu a:hover { color: white; }
    .left-menu a::after {
        content: ''; display: block; width: 0; height: 2px; background: #007bff; transition: width .3s;
    }
    .left-menu a:hover::after { width: 100%; }

    /* Menu bên phải */
    .right-menu { display: flex; align-items: center; gap: 15px; }

    .btn-settings {
        color: #adb5bd; text-decoration: none; font-size: 14px; transition: 0.3s;
    }
    .btn-settings:hover { color: white; }

    .btn-logout {
        background-color: #dc3545;
        color: white !important;
        text-decoration: none;
        padding: 6px 15px;
        border-radius: 20px;
        font-size: 13px;
        font-weight: bold;
        transition: 0.3s;
        border: 1px solid #dc3545;
    }
    .btn-logout:hover {
        background-color: transparent;
        color: #dc3545 !important;
    }

    /* 3. Class hỗ trợ: Dùng để bao quanh nội dung các trang khác nếu bị dính sát lề */
    .page-wrapper {
        padding: 20px 30px; /* Tạo khoảng cách cho nội dung bên dưới */
        max-width: 1200px; /* Giới hạn chiều rộng nội dung cho đẹp (tùy chọn) */
        margin: 0 auto;
    }
</style>

<div class="nav-bar">

    <div class="left-menu">
        <div style="font-size: 18px; font-weight: bold; color: white; margin-right: 10px;">
            HRM SYSTEM
        </div>

        <c:if test="${sessionScope.currentUser.role == 'ADMIN'}">
            <a href="admin?action=dashboard">Dashboard</a>
            <a href="admin?action=list">Nhân sự</a>
            <a href="admin?action=add_view">Thêm mới</a>
        </c:if>

        <c:if test="${sessionScope.currentUser.role == 'STAFF'}">
            <a href="staff?action=my_profile">Trang chủ</a>
        </c:if>
    </div>

    <div class="right-menu">
        <span style="color: #6c757d; font-size: 13px;">
            Xin chào, <b>${sessionScope.currentUser.ten}</b>
        </span>

        <c:if test="${sessionScope.currentUser.role == 'ADMIN'}">
            <a href="admin?action=settings" class="btn-settings">⚙️ Cài đặt</a>
        </c:if>
        <c:if test="${sessionScope.currentUser.role == 'STAFF'}">
            <a href="staff?action=settings" class="btn-settings">⚙️ Cài đặt</a>
        </c:if>

        <a href="login?action=logout" class="btn-logout">Đăng xuất</a>
    </div>

</div>