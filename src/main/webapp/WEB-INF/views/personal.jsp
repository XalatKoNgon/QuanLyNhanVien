<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<fmt:setLocale value="vi_VN"/>

<!DOCTYPE html>
<html>
<head>
    <title>Bàn Làm Việc - ${nv.ten}</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">

    <style>
        body { font-family: 'Segoe UI', sans-serif; background: #f4f6f9; padding-bottom: 40px; }

        /* Header chào mừng */
        .welcome-section {
            background: white;
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.05);
            margin-bottom: 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .welcome-text h2 { margin: 0; color: #333; }
        .welcome-text p { margin: 5px 0 0; color: #666; }

        /* Thông báo chấm công */
        .checkin-alert {
            background: #d1e7dd; color: #0f5132; border: 1px solid #badbcc;
            padding: 15px; border-radius: 8px; margin-bottom: 25px;
            display: flex; align-items: center; font-weight: 500;
        }
        .checkin-alert i { font-size: 20px; margin-right: 10px; }

        /* Grid thống kê */
        .stats-grid { display: flex; gap: 20px; margin-bottom: 30px; }
        .stat-card {
            flex: 1; background: white; padding: 20px; border-radius: 10px;
            box-shadow: 0 4px 6px rgba(0,0,0,0.05); text-align: center;
            border-top: 4px solid #ddd; transition: transform 0.2s;
        }
        .stat-card:hover { transform: translateY(-5px); }

        .stat-icon { font-size: 30px; margin-bottom: 10px; display: block; }
        .stat-value { font-size: 24px; font-weight: bold; display: block; margin: 5px 0; color: #333; }
        .stat-label { color: #777; font-size: 13px; text-transform: uppercase; letter-spacing: 0.5px; }

        .btn-small {
            display: inline-block; margin-top: 10px; padding: 6px 12px;
            border-radius: 20px; font-size: 12px; font-weight: bold;
            text-decoration: none; color: white; transition: 0.3s;
        }
        .btn-small:hover { opacity: 0.9; }

        /* Màu sắc riêng */
        .card-work { border-color: #0d6efd; }
        .card-work .stat-icon { color: #0d6efd; }

        .card-leave { border-color: #ffc107; }
        .card-leave .stat-icon { color: #ffc107; }
        .btn-leave { background-color: #ffc107; color: #333; }

        .card-salary { border-color: #198754; }
        .card-salary .stat-icon { color: #198754; }
        .btn-salary { background-color: #198754; }

        /* Bảng công việc */
        .task-box { background: white; border-radius: 10px; box-shadow: 0 4px 6px rgba(0,0,0,0.05); overflow: hidden; }
        .task-header { background: #343a40; color: white; padding: 15px 20px; font-weight: bold; }

        table { width: 100%; border-collapse: collapse; }
        td { padding: 15px 20px; border-bottom: 1px solid #eee; vertical-align: middle; }
        tr:last-child td { border-bottom: none; }

        .badge { padding: 5px 10px; border-radius: 4px; font-size: 11px; font-weight: bold; text-transform: uppercase; }
        .bg-new { background: #e7f1ff; color: #0d6efd; }
        .bg-done { background: #d1e7dd; color: #0f5132; }

        .action-link { color: #0d6efd; text-decoration: none; font-weight: bold; font-size: 13px; }
        .action-link:hover { text-decoration: underline; }
    </style>
</head>
<body>

<jsp:include page="menu.jsp" />

<div class="page-wrapper">

    <div class="welcome-section">
        <div class="welcome-text">
            <h2>Xin chào, ${nv.ten} 👋</h2>
            <p>Phòng ban: <b>${nv.phongBan}</b> | Mã NV: <b>#${nv.id}</b></p>
        </div>
        <div style="text-align: right;">
            <span style="font-size: 12px; color: #888;">Ngày hôm nay</span><br>
            <b style="font-size: 16px;"><%= java.time.LocalDate.now() %></b>
        </div>
    </div>

    <div class="checkin-alert">
        <i class="fas fa-check-circle"></i>
        <div>
            <c:if test="${not empty sessionScope.msgCheckin}">
                ${sessionScope.msgCheckin}
                <% session.removeAttribute("msgCheckin"); %>
            </c:if>
            <c:if test="${empty sessionScope.msgCheckin}">
                Hệ thống đã ghi nhận ngày công của bạn.
            </c:if>
        </div>
    </div>

    <div class="stats-grid">

        <div class="stat-card card-work">
            <i class="fas fa-briefcase stat-icon"></i>
            <span class="stat-value">${nv.ngayLam}</span>
            <span class="stat-label">Ngày công tháng này</span>
        </div>

        <div class="stat-card card-leave">
            <i class="fas fa-umbrella-beach stat-icon"></i>
            <span class="stat-value">${nv.soNgayNghi}</span>
            <span class="stat-label">Số ngày đã nghỉ</span>
            <br>
            <a href="staff?action=nghiphep" onclick="return confirm('Xác nhận đăng ký nghỉ hôm nay?')"
               class="btn-small btn-leave">
                + Xin nghỉ phép
            </a>
        </div>

        <div class="stat-card card-salary">
            <i class="fas fa-coins stat-icon"></i>
            <span class="stat-value" style="color: #198754;">
                    <fmt:formatNumber value="${nv.thucLinh}" type="number" maxFractionDigits="0"/> ₫
                </span>
            <span class="stat-label">Lương thực nhận (Dự kiến)</span>
            <br>
            <a href="staff?action=phieuluong" class="btn-small btn-salary">
                Xem chi tiết ➔
            </a>
        </div>
    </div>

    <div class="task-box">
        <div class="task-header">
            <i class="fas fa-tasks"></i> DANH SÁCH CÔNG VIỆC CẦN LÀM
        </div>

        <table>
            <c:forEach var="t" items="${tasks}">
                <tr>
                    <td width="60%">
                        <b style="font-size: 15px;">${t.tenViec}</b>
                    </td>
                    <td width="20%">
                        <c:if test="${t.trangThai == 'Mới tạo'}">
                            <span class="badge bg-new">Đang thực hiện</span>
                        </c:if>
                        <c:if test="${t.trangThai == 'Hoàn thành'}">
                            <span class="badge bg-done">Đã hoàn thành</span>
                        </c:if>
                    </td>
                    <td width="20%" style="text-align: right;">
                        <c:if test="${t.trangThai != 'Hoàn thành'}">
                            <a href="staff?action=update_task&taskId=${t.id}" class="action-link" style="color: #198754;">
                                <i class="far fa-check-square"></i> Đánh dấu xong
                            </a>
                        </c:if>
                        <c:if test="${t.trangThai == 'Hoàn thành'}">
                            <span style="color: #ccc;"><i class="fas fa-check"></i> Xong</span>
                        </c:if>
                    </td>
                </tr>
            </c:forEach>

            <c:if test="${empty tasks}">
                <tr>
                    <td colspan="3" style="text-align: center; padding: 40px; color: #999;">
                        <i class="far fa-clipboard" style="font-size: 40px; opacity: 0.3; margin-bottom: 10px;"></i><br>
                        Hiện tại bạn chưa có công việc nào được giao.
                    </td>
                </tr>
            </c:if>
        </table>
    </div>

</div> </body>
</html>