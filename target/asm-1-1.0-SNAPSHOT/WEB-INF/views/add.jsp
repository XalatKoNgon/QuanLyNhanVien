<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Thêm nhân viên</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        /* CSS cho form */
        .form-container {
            width: 50%;
            min-width: 400px; /* Đảm bảo không quá nhỏ trên màn hình hẹp */
            margin: 0 auto;
            background: white;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08); /* Đổ bóng nhẹ */
            border-top: 5px solid #007bff; /* Viền trên nổi bật */
        }

        .form-section h4 {
            color: #007bff;
            border-bottom: 2px solid #eee;
            padding-bottom: 5px;
            margin-top: 25px;
            margin-bottom: 20px;
        }

        /* Style cho từng nhóm input */
        .form-group {
            margin-bottom: 15px;
        }
        .form-group label {
            display: block;
            margin-bottom: 5px;
            font-weight: 600;
            color: #333;
        }

        /* Style chung cho input/select */
        .form-control {
            width: 100%;
            padding: 12px;
            border: 1px solid #ced4da;
            border-radius: 6px;
            box-sizing: border-box; /* Quan trọng để padding không làm tăng width */
            transition: border-color 0.3s, box-shadow 0.3s;
        }
        .form-control:focus {
            border-color: #80bdff;
            outline: 0;
            box-shadow: 0 0 0 0.2rem rgba(0, 123, 255, 0.25);
        }

        /* Style cho input chỉ đọc (Readonly) */
        .readonly-input {
            background-color: #e9ecef !important;
            color: #495057;
            cursor: not-allowed;
        }

        /* Style cho nút Submit */
        .btn-submit {
            background: #28a745; /* Màu xanh lá cây đẹp */
            color: white;
            padding: 12px;
            width: 100%;
            border: none;
            border-radius: 6px;
            margin-top: 20px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: background 0.3s;
        }
        .btn-submit:hover {
            background: #218838;
        }
    </style>
</head>
<body>

<jsp:include page="menu.jsp" />

<div class="page-wrapper">

    <div class="form-container">
        <h3 style="text-align: center; color: #007bff; margin-top: 0;">
            <i class="fas fa-user-plus"></i> THÊM NHÂN VIÊN & CẤP TÀI KHOẢN
        </h3>

        <form action="admin" method="post">
            <input type="hidden" name="action" value="create">

            <div class="form-section">
                <h4>1. Thông tin cá nhân</h4>

                <div class="form-group">
                    <label for="name">Họ tên:</label>
                    <input type="text" id="name" name="name" required class="form-control" />
                </div>

                <div class="form-group">
                    <label for="dept">Phòng ban:</label>
                    <select id="dept" name="dept" class="form-control">
                        <option value="IT">Công nghệ (IT)</option>
                        <option value="HR">Nhân sự (HR)</option>
                        <option value="KT">Kế toán (KT)</option>
                    </select>
                </div>

                <div class="form-group">
                    <label for="salary">Lương cơ bản (VNĐ):</label>
                    <input type="number" id="salary" name="salary" value="5000000" class="form-control" min="0" required />
                </div>
            </div>

            <hr style="border-top: 1px solid #eee;">

            <div class="form-section">
                <h4>2. Cấp tài khoản đăng nhập</h4>

                <div class="form-group">
                    <label for="username">Tên đăng nhập:</label>
                    <input type="text" id="username" name="username" placeholder="VD: user123" required class="form-control" />
                </div>

                <div class="form-group">
                    <label for="password">Mật khẩu:</label>
                    <input type="text" id="password" name="password" placeholder="VD: 123456" required class="form-control" />
                </div>

                <div class="form-group">
                    <label for="role">Quyền truy cập:</label>
                    <input type="text" id="role" value="Nhân viên (STAFF)" readonly class="form-control readonly-input" />
                    <input type="hidden" name="role" value="STAFF" />
                </div>
            </div>

            <button type="submit" class="btn-submit">
                <i class="fas fa-save"></i> LƯU NHÂN VIÊN & KÍCH HOẠT TÀI KHOẢN
            </button>
        </form>
    </div>
</div>
</body>
</html>