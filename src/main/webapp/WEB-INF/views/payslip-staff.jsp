<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<fmt:setLocale value="vi_VN"/>

<!DOCTYPE html>
<html>
<head>
    <title>Phiếu Lương Của Tôi</title>
    <style>
        body { font-family: sans-serif; padding: 30px; background: #f4f7f6; }
        .paper { background: white; width: 600px; margin: 0 auto; padding: 40px; box-shadow: 0 0 10px #ccc; }
        .btn { padding: 10px 20px; text-decoration: none; color: white; border-radius: 5px; }
        .btn-back { background: #007bff; }
        .btn-print { background: #333; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px;}
        th, td { border: 1px solid #ddd; padding: 10px; }
    </style>
</head>
<body>
<div class="paper">
    <h2 style="text-align: center; color: #007bff;">PHIẾU LƯƠNG CÁ NHÂN</h2>
    <p>Xin chào: <b>${nv.ten}</b></p>

    <table style="width: 100%; border-collapse: collapse; margin-top: 20px;">
        <tr>
            <th style="text-align: left; background: #eee;">Khoản mục</th>
            <th style="text-align: right; background: #eee;">Số tiền</th>
        </tr>

        <tr>
            <td>Lương Cơ Bản (Cố định)</td>
            <td style="text-align: right;">
                <fmt:formatNumber value="${nv.luong}" type="number" maxFractionDigits="0"/> VNĐ
            </td>
        </tr>

        <tr>
            <td>
                Lương theo ngày công (${nv.ngayLam} ngày) <br>
                <i style="font-size: 12px; color: gray;">(Đơn giá: <fmt:formatNumber value="${nv.luong/26}" type="number" maxFractionDigits="0"/> đ/ngày)</i>
            </td>
            <td style="text-align: right; color: blue;">
                + <fmt:formatNumber value="${(nv.luong/26) * nv.ngayLam}" type="number" maxFractionDigits="0"/> VNĐ
            </td>
        </tr>

        <tr style="background-color: #f9f9f9; border-top: 2px solid #000;">
            <td style="font-weight: bold;">TỔNG</td>
            <td style="text-align: right; color: red; font-weight: bold; font-size: 1.2em;">
                <fmt:formatNumber value="${nv.thucLinh}" type="number" maxFractionDigits="0"/> VNĐ
            </td>
        </tr>
    </table>
    <div style="margin-top: 30px; text-align: center;">
        <a href="#" onclick="window.print()" class="btn btn-print">🖨️ In Phiếu</a>
        <a href="staff?action=my_profile" class="btn btn-back">⬅ Quay lại Trang chủ</a>
    </div>
</div>
</body>
</html>