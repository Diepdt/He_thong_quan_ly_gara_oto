<%@ page import="model.Salesperson" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Lấy thông tin Salesperson từ session [cite: 592]
    Salesperson salesperson = (Salesperson) session.getAttribute("salesperson");

    // Nếu chưa đăng nhập, đẩy về trang Login
    if (salesperson == null) {
        // Sử dụng context path để chuyển hướng chính xác
        response.sendRedirect(request.getContextPath() + "/user/Login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Trang chủ Nhân viên</title>
    <style>
        /* CSS đã được cập nhật để căn giữa */
        body {
            font-family: Arial, sans-serif;
            padding: 20px;
            text-align: center; /* 1. Căn giữa nội dung toàn trang */
        }
        .container {
            border: 1px solid #ccc;
            padding: 20px;
            border-radius: 8px;
            width: 400px;
            margin: 0 auto; /* 2. Căn giữa khung container chính */
        }
        .label {
            font-weight: bold;
            min-width: 100px;
            display: inline-block;
        }
        .info {
            margin-bottom: 20px;
            text-align: left; /* 3. Căn trái phần thông tin cho gọn gàng giống mẫu */
            padding-left: 15px;
        }
        .button {
            background-color: #00FFFF; /* Màu xanh cyan */
            border: none;
            padding: 10px 20px;
            font-size: 16px;
            cursor: pointer;
            display: block;
            width: 90%;
            margin: 15px auto; /* 4. Căn giữa các nút bấm */
            text-align: center;
            text-decoration: none;
            color: black;
        }
    </style>
</head>
<body>

<div class="container">
    <h2>Salesperson home</h2>

    <div class="info">
        <span class="label">Salesperson</span>
        <span><%= salesperson.getFullname() %></span>
    </div>

    <a href="ManageCar.jsp" class="button">Manage car</a>

    <a href="FindCustomer.jsp" class="button">Payment</a>

</div>

</body>
</html>