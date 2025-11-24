<%@ page import="model.Customer" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Lấy thông tin Customer từ session
    Customer customer = (Customer) session.getAttribute("customer");

    // Nếu chưa đăng nhập hoặc không phải customer, đẩy về trang Login
    if (customer == null) {
        response.sendRedirect(request.getContextPath() + "/user/Login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Trang chủ Khách hàng</title>
    <style>
        body { font-family: Arial, sans-serif; padding: 20px; text-align: center;}
        .container { border: 1px solid #ccc; padding: 20px; border-radius: 8px; width: 400px; margin: 0 auto; }
        .info { margin-bottom: 20px; text-align: left;}
        .btn {
            background-color: #00FFFF;
            border: none; padding: 10px 20px;
            text-decoration: none; color: black;
            display: inline-block; margin: 5px;
            cursor: pointer;
        }
    </style>
</head>
<body>

<div class="container">
    <h2>Customer Home</h2>

    <div class="info">
        <p><strong>Name:</strong> <%= customer.getFullname() %></p>
        <p><strong>Phone number:</strong> <%= customer.getPhoneNumber() %></p>
    </div>

    <a href="#" class="btn">Add appointment</a>

</div>

</body>
</html>