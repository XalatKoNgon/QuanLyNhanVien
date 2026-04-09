<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<fmt:setLocale value="vi_VN"/>

<!DOCTYPE html>
<html>
<head>
    <title>Danh sách nhân viên</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">

    <style>
        body { font-family: 'Segoe UI', sans-serif; background-color: #f8f9fa; padding: 20px; }

        /* --- STYLE CHO BẢNG --- */
        table {
            width: 100%;
            border-collapse: separate; /* Để bo góc bảng */
            border-spacing: 0;
            background: white;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
            margin-top: 15px;
        }

        th {
            background-color: #343a40;
            color: white;
            padding: 15px;
            text-align: left;
            text-transform: uppercase;
            font-size: 12px;
            letter-spacing: 0.5px;
        }

        td {
            border-bottom: 1px solid #eee;
            padding: 12px 15px;
            vertical-align: middle;
            color: #444;
        }

        tr:hover { background-color: #f1f3f5; } /* Hiệu ứng khi di chuột vào dòng */

        /* --- CSS GRID CHO CÁC NÚT (QUAN TRỌNG NHẤT) --- */
        .action-grid {
            display: grid;
            grid-template-columns: 1fr 1fr; /* Chia làm 2 cột bằng nhau */
            gap: 6px; /* Khoảng cách giữa các nút */
            min-width: 180px; /* Đảm bảo cột không bị bóp méo */
        }

        .btn-action {
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 8px 0; /* Độ cao nút */
            text-decoration: none;
            border-radius: 4px;
            font-size: 12px;
            font-weight: 600;
            color: white !important;
            transition: all 0.2s;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
            text-transform: uppercase;
        }

        .btn-action:hover {
            transform: translateY(-2px); /* Nút nảy lên nhẹ khi di chuột */
            box-shadow: 0 4px 8px rgba(0,0,0,0.15);
            opacity: 0.95;
        }

        .btn-action i { margin-right: 5px; } /* Khoảng cách icon và chữ */

        /* --- MÀU SẮC --- */
        .btn-green  { background: linear-gradient(to bottom right, #28a745, #218838); }
        .btn-blue   { background: linear-gradient(to bottom right, #007bff, #0069d9); }
        .btn-yellow {
            background: linear-gradient(to bottom right, #ffc107, #e0a800);
            color: #333 !important;
        }
        .btn-red    { background: linear-gradient(to bottom right, #dc3545, #c82333); }

        /* Style cho form lọc */
        .filter-box {
            background: white; padding: 15px; border-radius: 8px;
            display: flex; gap: 10px; align-items: center;
            box-shadow: 0 2px 5px rgba(0,0,0,0.05);
        }
        select, input { padding: 8px; border: 1px solid #ddd; border-radius: 4px; outline: none; }
        button { padding: 8px 15px; background: #333; color: white; border: none; border-radius: 4px; cursor: pointer; }

    </style>
</head>
<body>
<jsp:include page="menu.jsp" />

<div class="page-wrapper">

<h3>📋 DANH SÁCH NHÂN VIÊN</h3>

<form action="admin" method="get" class="filter-box">
    <input type="hidden" name="action" value="list">
    <b><i class="fas fa-filter"></i> Bộ lọc:</b>
    <select name="dept" onchange="this.form.submit()">
        <option value="ALL">-- Tất cả phòng ban --</option>
        <option value="IT" ${param.dept=='IT'?'selected':''}>Công nghệ (IT)</option>
        <option value="HR" ${param.dept=='HR'?'selected':''}>Nhân sự (HR)</option>
        <option value="KT" ${param.dept=='KT'?'selected':''}>Kế toán (KT)</option>
    </select>
    <input type="text" name="keyword" value="${param.keyword}" placeholder="Nhập tên nhân viên...">
    <button>Tìm kiếm</button>
</form>

<table>
    <thead>
    <tr>
        <th style="width: 50px;">ID</th>
        <th style="width: 15%;">Họ Tên</th>
        <th>Phòng</th>
        <th style="width: 25%;">Tiến độ công việc</th>
        <th>Lương Cứng</th>
        <th style="text-align: center;">Ngày công</th>
        <th style="text-align: center;">Nghỉ</th>
        <th style="width: 200px;">Hành động</th>
    </tr>
    </thead>

    <tbody>
    <c:forEach var="nv" items="${danhSachNV}">
        <tr>
            <td><b>#${nv.id}</b></td>
            <td style="font-weight: bold; color: #2c3e50;">${nv.ten}</td>
            <td><span style="background: #e9ecef; padding: 3px 8px; border-radius: 10px; font-size: 11px; font-weight: bold;">${nv.phongBan}</span></td>

            <td style="vertical-align: top;">
                <ul style="margin: 0; padding-left: 15px; font-size: 12px; color: #555;">
                    <c:forEach var="task" items="${allTasks}">
                        <c:if test="${task.maNhanVien == nv.id}">
                            <li style="margin-bottom: 3px;">
                                    ${task.tenViec}
                                <c:if test="${task.trangThai == 'Mới tạo'}">
                                    <span style="color: blue;">(Mới)</span>
                                </c:if>
                                <c:if test="${task.trangThai == 'Hoàn thành'}">
                                    <span style="color: green;">(✓)</span>
                                </c:if>
                                <a href="admin?action=delete_task&taskId=${task.id}&empId=${nv.id}" onclick="return confirm('Xóa?')" style="color: red; text-decoration: none; margin-left: 3px;">&times;</a>
                            </li>
                        </c:if>
                    </c:forEach>
                </ul>
                <div style="margin-top: 5px; font-size: 11px;">
                    <a href="admin?action=view_tasks&id=${nv.id}" style="text-decoration: none; color: #007bff;">+ Quản lý việc</a>
                </div>
            </td>

            <td style="font-family: monospace; font-size: 13px;">
                <fmt:formatNumber value="${nv.luong}" type="number" maxFractionDigits="0"/> ₫
            </td>

            <td style="font-weight: bold; text-align: center; color: #28a745;">${nv.ngayLam}</td>
            <td style="font-weight: bold; text-align: center; color: #dc3545;">${nv.soNgayNghi}</td>

            <td>
                <div class="action-grid">
                    <a href="admin?action=checkin&id=${nv.id}" class="btn-action btn-green" title="Chấm công">
                        <i class="fas fa-clock"></i> C.Công
                    </a>

                    <a href="admin?action=phieuluong&id=${nv.id}" class="btn-action btn-blue" title="Phiếu lương">
                        <i class="fas fa-print"></i> Phiếu
                    </a>

                    <c:set var="userRole" value="${sessionScope.currentUser.role}" />
                    <c:if test="${userRole == 'ADMIN'}">
                        <a href="admin?action=edit&id=${nv.id}" class="btn-action btn-yellow">
                            <i class="fas fa-edit"></i> Sửa
                        </a>

                        <a href="admin?action=delete&id=${nv.id}" onclick="return confirm('Bạn có chắc chắn muốn xoá?')" class="btn-action btn-red">
                            <i class="fas fa-trash"></i> Xoá
                        </a>
                    </c:if>
                </div>
            </td>
        </tr>
    </c:forEach>
    </tbody>
</table>
</div>
</body>
</html>