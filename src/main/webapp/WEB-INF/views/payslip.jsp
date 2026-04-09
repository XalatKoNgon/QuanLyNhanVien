<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %> <!DOCTYPE html>
<fmt:setLocale value="vi_VN"/>
<html>
<head>
    <title>Phiếu Lương Chi Tiết</title>
    <style>
        body { font-family: 'Times New Roman', serif; background: #555; padding: 30px; }

        /* Khung giấy A4 */
        .paper {
            background: white;
            width: 700px;
            margin: 0 auto;
            padding: 40px;
            box-shadow: 0 0 15px rgba(0,0,0,0.3);
        }

        /* Header */
        .header { text-align: center; border-bottom: 3px double #333; padding-bottom: 20px; margin-bottom: 30px; }
        .header h1 { margin: 0; text-transform: uppercase; letter-spacing: 2px; }
        .header p { margin: 5px 0; color: #666; font-style: italic; }

        /* Thông tin nhân viên */
        .info-group { display: flex; justify-content: space-between; margin-bottom: 10px; }
        .label { font-weight: bold; color: #444; }

        /* Bảng chi tiết */
        .salary-table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        .salary-table th, .salary-table td { border: 1px solid #ccc; padding: 12px; text-align: left; }
        .salary-table th { background: #f4f4f4; }
        .amount { text-align: right; font-family: 'Courier New', monospace; font-weight: bold; }

        /* Tổng kết */
        .total-box {
            margin-top: 20px; padding: 15px; background: #e8f5e9;
            border: 2px solid #4CAF50; text-align: right; font-size: 1.2em;
        }

        /* Nút bấm (Sẽ ẩn đi khi in) */
        .actions { margin-top: 20px; text-align: center; }
        .btn { padding: 10px 20px; text-decoration: none; color: white; border-radius: 5px; margin: 0 5px; }
        .btn-print { background: #333; }
        .btn-back { background: #666; }

        @media print {
            body { background: white; padding: 0; }
            .paper { box-shadow: none; width: 100%; }
            .actions { display: none; } /* Ẩn nút khi in */
        }
    </style>
</head>
<body>

<div class="paper">
    <div class="header">
        <h1>PHIẾU LƯƠNG NHÂN VIÊN</h1>
        <p>Tháng 11 - Năm 2025</p>
        <p>Công ty Giải pháp Công nghệ HRM</p>
    </div>

    <div class="info-group">
        <span><span class="label">Mã NV:</span> #${nv.id}</span>
        <span><span class="label">Phòng ban:</span> ${nv.phongBan}</span>
    </div>
    <div class="info-group">
        <span><span class="label">Họ và tên:</span> ${nv.ten}</span>
        <span><span class="label">Ngày in:</span> <%= java.time.LocalDate.now() %></span>
    </div>

    <table class="salary-table">
        <tr>
            <th>Khoản mục</th>
            <th>Chi tiết</th>
            <th style="text-align: right;">Thành tiền ($)</th>
        </tr>
        <tr>
            <td>Lương Cơ Bản</td>
            <td>Mức lương thỏa thuận</td>
            <td class="amount">${nv.luong}</td>
        </tr>
        <tr>
            <td>Ngày Công Thực Tế</td>
            <td>${nv.ngayLam} ngày công</td>
            <td class="amount" style="color: green;">+ <fmt:formatNumber value="${(nv.luong / 26) * nv.ngayLam}" maxFractionDigits="0"/></td>
        </tr>
        <tr>
            <td>Nghỉ Phép</td>
            <td>${nv.soNgayNghi} ngày (Không lương)</td>
            <td class="amount" style="color: red;">0</td>
        </tr>
    </table>

    <div class="total-box">
        <span class="label">THỰC LĨNH:</span>
        <strong style="color: #2e7d32; margin-left: 20px;">${nv.thucLinh} $</strong>
    </div>

    <div style="margin-top: 50px; display: flex; justify-content: space-between; text-align: center;">
        <div>
            <p><b>Người lập phiếu</b></p>
            <br><br>
            <p>(Ký tên)</p>
        </div>
        <div>
            <p><b>Người nhận tiền</b></p>
            <br><br>
            <p>${nv.ten}</p>
        </div>
    </div>
</div>

<div class="actions">
    <a href="#" onclick="window.print()" class="btn btn-print">🖨️ IN PHIẾU LƯƠNG</a>
    <c:choose>
        <c:when test="${sessionScope.currentUser.role == 'ADMIN'}">
            <a href="admin?action=list" class="btn btn-back">⬅ Quay lại Danh sách</a>
        </c:when>

        <c:otherwise>
            <a href="staff?action=my_profile" class="btn btn-back">⬅ Quay lại Trang chủ</a>
        </c:otherwise>
    </c:choose>
</div>

</body>
</html>