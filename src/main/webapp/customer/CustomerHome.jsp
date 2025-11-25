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
        <div style="margin-bottom: 10px;">
            <span class="label">Fullname:</span>
            <span><%= customer.getFullname() %></span>
        </div>

        <div style="margin-bottom: 10px;">
            <span class="label">Phone:</span>
            <span><%= customer.getPhoneNumber() %></span>
        </div>

        <div style="margin-bottom: 10px;">
            <span class="label">Email:</span>
            <span><%= customer.getEmail() %></span>
        </div>

        <div style="margin-bottom: 10px;">
            <span class="label">Address:</span>
            <span><%= customer.getAddress() %></span>
        </div>
    </div>

    <a href="#" class="btn">Add appointment</a>

</div>

</body>
</html>