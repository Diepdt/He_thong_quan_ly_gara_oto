<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Quản lý thông tin xe</title>
    <style>
        body { font-family: Arial, sans-serif; text-align: center; padding: 20px; }
        .menu-box { width: 300px; margin: 0 auto; border: 1px solid #ccc; padding: 20px; border-radius: 8px; }
        /* Dùng chung class btn cho cả thẻ a và button */
        .btn {
            display: block;
            width: 100%;
            padding: 10px 0; /* Padding trên dưới, bỏ trái phải để căn chuẩn chiều rộng */
            margin: 10px 0;
            background-color: #00FFFF;
            text-decoration: none;
            color: black;
            border: 1px solid #00cccc; /* Thêm viền nhẹ */
            cursor: pointer;
            font-size: 16px;
            box-sizing: border-box; /* Quan trọng: giúp padding không làm vỡ khung */
            text-align: center;
        }
        .success { color: green; font-weight: bold; margin-bottom: 10px; }
    </style>
</head>
<body>

<%
    String msg = (String) session.getAttribute("message");
    if(msg != null) {
%>
<div class="success"><%= msg %></div>
<%
        session.removeAttribute("message"); // Xóa message sau khi hiện để F5 không hiện lại
    }
%>

<div class="menu-box">
    <h3>Manage Car</h3>
    <a href="AddCar.jsp" class="btn">Add car</a>
    <a href="#" class="btn">Update car</a>
    <a href="#" class="btn">Delete car</a>
</div>
</body>
</html>