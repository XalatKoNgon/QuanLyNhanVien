<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<fmt:setLocale value="vi_VN"/>

<!DOCTYPE html>
<html>
<head>
    <title>Dashboard Quản Trị - HRM System</title>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">

    <style>
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background-color: #f4f7f6; margin: 0; padding: 20px; }
        .stats-container { display: flex; gap: 20px; margin-bottom: 30px; }
        .card { flex: 1; background: white; border-radius: 10px; padding: 25px; box-shadow: 0 4px 15px rgba(0, 0, 0, 0.05); display: flex; align-items: center; justify-content: space-between; transition: transform 0.3s; }
        .card:hover { transform: translateY(-5px); }
        .card-info h3 { margin: 0; font-size: 14px; color: #888; text-transform: uppercase; letter-spacing: 1px; }
        .card-info p { margin: 5px 0 0; font-size: 28px; font-weight: bold; color: #333; }
        .card-icon { width: 60px; height: 60px; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-size: 24px; color: white; }
        .blue { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); }
        .green { background: linear-gradient(135deg, #2af598 0%, #009efd 100%); }
        .orange { background: linear-gradient(135deg, #f6d365 0%, #fda085 100%); }
        .content-row { display: flex; gap: 20px; }
        .chart-box { flex: 1; background: white; padding: 20px; border-radius: 10px; box-shadow: 0 4px 15px rgba(0, 0, 0, 0.05); text-align: center; }
    </style>
</head>
<body>

<jsp:include page="menu.jsp" />

<div class="page-wrapper">

    <div style="margin-bottom: 20px; display: flex; justify-content: space-between; align-items: end;">
        <div>
            <h2 style="margin: 0; color: #333;">👋 Xin chào Admin,</h2>
            <span style="color: #666;">Dưới đây là báo cáo tổng quan hôm nay.</span>
        </div>

        <form action="admin" method="get" style="background: white; padding: 10px; border-radius: 8px; box-shadow: 0 2px 5px rgba(0,0,0,0.05);">
            <input type="hidden" name="action" value="dashboard">

            <label style="font-weight: bold; color: #555; margin-right: 10px;">📊 Lọc dữ liệu:</label>
            <select name="dept" onchange="this.form.submit()" style="padding: 8px; border-radius: 4px; border: 1px solid #ddd;">
                <option value="ALL">🏢 Toàn bộ công ty</option>
                <option value="IT" ${currentDept == 'IT' ? 'selected' : ''}>💻 Công nghệ (IT)</option>
                <option value="HR" ${currentDept == 'HR' ? 'selected' : ''}>👥 Nhân sự (HR)</option>
                <option value="KT" ${currentDept == 'KT' ? 'selected' : ''}>💰 Kế toán (KT)</option>
            </select>
        </form>
    </div>

    <div class="stats-container">
        <div class="card">
            <div class="card-info">
                <h3>Tổng Nhân Viên</h3>
                <p>${totalEmp}</p>
            </div>
            <div class="card-icon blue"><i class="fas fa-users"></i></div>
        </div>

        <div class="card">
            <div class="card-info">
                <h3>Lương Phải Trả</h3>
                <p>
                    <fmt:formatNumber value="${totalPayable}" type="number" maxFractionDigits="0"/> VNĐ
                </p>
            </div>
            <div class="card-icon orange"><i class="fas fa-coins"></i></div>
        </div>
    </div>

    <h3 style="margin: 20px 0 10px 0; color: #555;">📋 Tình Hình Công Việc</h3>

    <div class="stats-container">
        <div class="card" style="border-left: 5px solid #e74a3b;">
            <div class="card-info">
                <h3>Đang Thực Hiện</h3>
                <p style="color: #e74a3b;">${taskNew}</p>
            </div>
            <div class="card-icon" style="background: linear-gradient(135deg, #e74a3b 0%, #ff6b6b 100%);">
                <i class="fas fa-hourglass-half"></i>
            </div>
        </div>

        <div class="card" style="border-left: 5px solid #1cc88a;">
            <div class="card-info">
                <h3>Đã Hoàn Thành</h3>
                <p style="color: #1cc88a;">${taskDone}</p>
            </div>
            <div class="card-icon" style="background: linear-gradient(135deg, #1cc88a 0%, #2ecc71 100%);">
                <i class="fas fa-check-circle"></i>
            </div>
        </div>

        <div class="card" style="border-left: 5px solid #36b9cc;">
            <div class="card-info">
                <h3>Tỷ Lệ Hoàn Thành</h3>
                <p style="color: #36b9cc;">
                    <c:if test="${(taskNew + taskDone) > 0}">
                        <fmt:formatNumber value="${(taskDone * 100) / (taskNew + taskDone)}" maxFractionDigits="0"/>%
                    </c:if>
                    <c:if test="${(taskNew + taskDone) == 0}">0%</c:if>
                </p>
            </div>
            <div class="card-icon" style="background: linear-gradient(135deg, #36b9cc 0%, #4e73df 100%);">
                <i class="fas fa-percentage"></i>
            </div>
        </div>
    </div>

    <div class="content-row">
        <div class="chart-box" style="flex: 1;">
            <h3 style="margin-top: 0; color: #555;">Cơ Cấu Phòng Ban</h3>
            <canvas id="pieChart" style="max-height: 300px;"></canvas>
        </div>

        <div class="chart-box" style="flex: 2;">
            <h3 style="margin-top: 0; color: #555;">Thống Kê Lương & Ngày Công</h3>
            <canvas id="mixedChart" style="max-height: 300px;"></canvas>
        </div>
    </div>

</div> <script>
    // --- 1. VẼ BIỂU ĐỒ TRÒN (PIE) ---
    const ctxPie = document.getElementById('pieChart').getContext('2d');
    new Chart(ctxPie, {
        type: 'doughnut',
        data: {
            labels: ['IT (Công nghệ)', 'HR (Nhân sự)', 'Kế toán'],
            datasets: [{
                data: [${countIT}, ${countHR}, ${countKT}],
                backgroundColor: ['#4e73df', '#1cc88a', '#36b9cc'],
                hoverOffset: 4
            }]
        },
        options: { maintainAspectRatio: false }
    });

    // --- 2. VẼ BIỂU ĐỒ KẾT HỢP (BAR & LINE) ---
    const ctxMixed = document.getElementById('mixedChart').getContext('2d');
    new Chart(ctxMixed, {
        data: {
            labels: [${chartNames}],
            datasets: [
                {
                    type: 'bar',
                    label: 'Lương Thực Lĩnh (VNĐ)',
                    data: [${chartSalaries}],
                    backgroundColor: 'rgba(54, 162, 235, 0.6)',
                    borderColor: 'rgba(54, 162, 235, 1)',
                    borderWidth: 1,
                    yAxisID: 'y',
                    order: 2
                },
                {
                    type: 'line',
                    label: 'Ngày Công',
                    data: [${chartDays}],
                    borderColor: '#FF5733',
                    backgroundColor: '#FF5733',
                    borderWidth: 3,
                    pointRadius: 5,
                    tension: 0.3,
                    yAxisID: 'y1',
                    order: 1
                }
            ]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            scales: {
                y: {
                    type: 'linear',
                    display: true,
                    position: 'left',
                    title: { display: true, text: 'Số Tiền (VNĐ)' }
                },
                y1: {
                    type: 'linear',
                    display: true,
                    position: 'right',
                    title: { display: true, text: 'Ngày Công' },
                    grid: { drawOnChartArea: false },
                    min: 0,
                    max: 30
                }
            }
        }
    });
</script>

</body>
</html>