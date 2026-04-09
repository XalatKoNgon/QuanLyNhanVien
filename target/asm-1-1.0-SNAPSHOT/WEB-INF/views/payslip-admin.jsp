<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<fmt:setLocale value="vi_VN"/>

<!DOCTYPE html>
<html>
<head>
    <title>Phiếu Lương (Admin View)</title>
    <style>
        body { font-family: sans-serif; padding: 30px; background: #eee; }
        .paper { background: white; width: 600px; margin: 0 auto; padding: 40px; box-shadow: 0 0 10px #ccc; }
        .btn { padding: 10px 20px; text-decoration: none; color: white; border-radius: 5px; display: inline-block; margin: 0 5px;}
        .btn-back { background: #666; }
        .btn-print { background: #333; }

        /* Style cho bảng */
        table { width: 100%; border-collapse: collapse; margin-top: 20px;}
        th, td { border: 1px solid #ddd; padding: 12px; font-size: 14px; }
        th { background-color: #f8f9fa; text-align: left; }
        .amount { text-align: right; font-family: monospace; font-size: 15px; font-weight: bold; }
    </style>
</head>
<body>
<div class="paper">
    <h2 style="text-align: center; border-bottom: 2px solid #333; padding-bottom: 15px;">PHIẾU LƯƠNG NHÂN VIÊN</h2>

    <div style="display: flex; justify-content: space-between; margin-bottom: 20px;">
        <p>Họ tên: <b>${nv.ten}</b></p>
        <p>Phòng ban: <b>${nv.phongBan}</b></p>
    </div>

    <c:set var="luongNgayCong" value="${(nv.luong / 26) * nv.ngayLam}" />

    <table>
        <tr>
            <th>Khoản mục</th>
            <th style="text-align: right;">Số tiền</th>
        </tr>

        <tr>
            <td>Lương Cơ Bản (Cố định)</td>
            <td class="amount">
                <fmt:formatNumber value="${nv.luong}" type="number" maxFractionDigits="0"/> VNĐ
            </td>
        </tr>

        <tr>
            <td>
                Lương theo ngày công <br>
                <i style="color: gray; font-size: 12px;">(Làm việc: ${nv.ngayLam} ngày)</i>
            </td>
            <td class="amount" style="color: blue;">
                + <fmt:formatNumber value="${luongNgayCong}" type="number" maxFractionDigits="0"/> VNĐ
            </td>
        </tr>

        <tr style="background: #f1f1f1; border-top: 2px solid #333;">
            <td><b>TỔNG</b></td>
            <td class="amount" style="color: red; font-size: 1.3em;">
                <fmt:formatNumber value="${nv.luong + luongNgayCong}" type="number" maxFractionDigits="0"/> VNĐ
            </td>
        </tr>
    </table>

    <div style="margin-top: 30px; text-align: center;">
        <a href="#" onclick="window.print()" class="btn btn-print">🖨️ In Phiếu</a>
        <a href="admin?action=list" class="btn btn-back">⬅ Quay lại Danh sách</a>
    </div>
</div>
</body>
</html>