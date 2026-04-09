<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Quản Lý Công Việc - ${nv.ten}</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">

    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f4f6f9;
            margin: 0; padding: 20px;
        }

        .main-card {
            max-width: 900px;
            margin: 0 auto;
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 6px rgba(0,0,0,0.05);
        }

        /* Tiêu đề và nút quay lại */
        .header-section {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
            border-bottom: 2px solid #eee;
            padding-bottom: 15px;
        }

        .header-section h2 { margin: 0; color: #333; }
        .back-btn {
            text-decoration: none; color: #666; font-weight: 500;
            display: flex; align-items: center; gap: 5px;
            transition: 0.3s;
        }
        .back-btn:hover { color: #007bff; }

        /* Form giao việc */
        .add-task-box {
            background: #eefff0; /* Màu nền xanh nhạt dễ chịu */
            padding: 20px;
            border-radius: 8px;
            border: 1px dashed #28a745;
            margin-bottom: 30px;
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .task-input {
            flex: 1; /* Chiếm hết chiều rộng còn lại */
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 5px;
            outline: none;
            font-size: 14px;
        }
        .task-input:focus { border-color: #28a745; box-shadow: 0 0 5px rgba(40, 167, 69, 0.3); }

        .btn-add {
            background: #28a745; color: white;
            padding: 10px 20px; border: none; border-radius: 5px;
            cursor: pointer; font-weight: bold;
            display: flex; align-items: center; gap: 5px;
            transition: 0.3s;
        }
        .btn-add:hover { background: #218838; transform: translateY(-2px); }

        /* Bảng công việc */
        table { width: 100%; border-collapse: collapse; }
        th {
            text-align: left; padding: 15px;
            background-color: #343a40; color: white;
            font-size: 13px; text-transform: uppercase;
        }
        td {
            padding: 12px 15px; border-bottom: 1px solid #eee;
            vertical-align: middle; color: #444;
        }
        tr:hover { background-color: #f8f9fa; }

        /* Trạng thái (Badges) */
        .badge { padding: 5px 10px; border-radius: 20px; font-size: 12px; font-weight: bold; display: inline-block;}
        .badge-new { background-color: #e3f2fd; color: #0d47a1; border: 1px solid #bbdefb; }
        .badge-done { background-color: #d4edda; color: #155724; border: 1px solid #c3e6cb; }

        /* Nút hành động trong bảng */
        .btn-action {
            text-decoration: none;
            padding: 6px 12px;
            border-radius: 4px;
            font-size: 12px;
            font-weight: bold;
            display: inline-flex; align-items: center; gap: 5px;
            transition: 0.2s;
        }
        .btn-complete { background-color: white; border: 1px solid #28a745; color: #28a745; }
        .btn-complete:hover { background-color: #28a745; color: white; }

        .btn-undo { background-color: #f8f9fa; border: 1px solid #6c757d; color: #6c757d; }
        .btn-undo:hover { background-color: #6c757d; color: white; }

        .btn-delete { background-color: white; border: 1px solid #dc3545; color: #dc3545; }
        .btn-delete:hover { background-color: #dc3545; color: white; }

    </style>
</head>
<body>

<jsp:include page="menu.jsp" />

<div class="page-wrapper">

<div class="main-card">

    <div class="header-section">
        <div>
            <h2 style="font-size: 20px;">💼 Quản Lý Công Việc</h2>
            <span style="color: #666;">Nhân viên: <b style="color: #007bff; font-size: 18px;">${nv.ten}</b></span>
        </div>
        <a href="admin?action=list" class="back-btn">
            <i class="fas fa-arrow-left"></i> Quay lại danh sách
        </a>
    </div>

    <form action="admin" method="post" class="add-task-box">
        <input type="hidden" name="action" value="add_task">
        <input type="hidden" name="empId" value="${nv.id}">

        <i class="fas fa-tasks" style="color: #28a745; font-size: 20px;"></i>
        <input type="text" name="tenViec" class="task-input" placeholder="Nhập nội dung công việc mới cần giao..." required autocomplete="off">
        <button type="submit" class="btn-add">
            <i class="fas fa-plus-circle"></i> Giao việc
        </button>
    </form>

    <table>
        <thead>
        <tr>
            <th style="width: 45%;">Nội dung công việc</th>
            <th style="width: 15%;">Trạng Thái</th>
            <th style="width: 25%;">Cập nhật tiến độ</th>
            <th style="width: 15%; text-align: center;">Xóa</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="t" items="${tasks}">
            <tr>
                <td style="font-size: 15px; font-weight: 500;">${t.tenViec}</td>

                <td>
                    <c:if test="${t.trangThai == 'Mới tạo'}">
                                <span class="badge badge-new">
                                    <i class="fas fa-spinner fa-spin" style="font-size: 10px;"></i> Đang làm
                                </span>
                    </c:if>
                    <c:if test="${t.trangThai == 'Hoàn thành'}">
                                <span class="badge badge-done">
                                    <i class="fas fa-check"></i> Hoàn thành
                                </span>
                    </c:if>
                </td>

                <td>
                    <c:if test="${t.trangThai != 'Hoàn thành'}">
                        <a href="admin?action=update_task_status&taskId=${t.id}&empId=${nv.id}&status=Hoàn thành" class="btn-action btn-complete">
                            <i class="fas fa-check-circle"></i> Đánh dấu xong
                        </a>
                    </c:if>
                    <c:if test="${t.trangThai == 'Hoàn thành'}">
                        <a href="admin?action=update_task_status&taskId=${t.id}&empId=${nv.id}&status=Mới tạo" class="btn-action btn-undo">
                            <i class="fas fa-undo"></i> Hoàn tác
                        </a>
                    </c:if>
                </td>

                <td style="text-align: center;">
                    <a href="admin?action=delete_task&taskId=${t.id}&empId=${nv.id}"
                       onclick="return confirm('Bạn chắc chắn muốn xóa việc này?')"
                       class="btn-action btn-delete" title="Xóa công việc này">
                        <i class="fas fa-trash-alt"></i> Xóa
                    </a>
                </td>
            </tr>
        </c:forEach>

        <c:if test="${empty tasks}">
            <tr>
                <td colspan="4" style="text-align:center; padding: 40px; color:#999;">
                    <i class="fas fa-clipboard-list" style="font-size: 40px; margin-bottom: 10px; opacity: 0.3;"></i><br>
                    Hiện chưa có công việc nào được giao cho nhân viên này.
                </td>
            </tr>
        </c:if>
        </tbody>
    </table>
</div>
</div>
</body>
</html>