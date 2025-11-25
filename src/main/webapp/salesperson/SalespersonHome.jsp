<%@ page import="model.Salesperson" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    Salesperson salesperson = (Salesperson) session.getAttribute("salesperson");
    if (salesperson == null) {
        response.sendRedirect(request.getContextPath() + "/user/Login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>SalespersonHome</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            padding: 20px;
            text-align: center;
        }
        .container {
            border: 1px solid #ccc;
            padding: 20px;
            border-radius: 8px;
            width: 400px;
            margin: 0 auto;
        }
        .label { font-weight: bold; min-width: 100px; display: inline-block; }
        .info { margin-bottom: 20px; text-align: left; padding-left: 15px; }
        .button {
            background-color: #00FFFF;
            border: none;
            padding: 10px 20px;
            font-size: 16px;
            cursor: pointer;
            display: block;
            width: 90%;
            margin: 15px auto;
            text-align: center;
            text-decoration: none;
            color: black;
        }
    </style>
</head>
<body>

<%
    String msg = (String) session.getAttribute("message");
    if(msg != null) {
%>
<script type="text/javascript">
    alert("<%= msg %>");
</script>
<%
        // Xóa message để refresh trang không hiện lại
        session.removeAttribute("message");
    }
%>
<div class="container">
    <h2>Salesperson home</h2>

    <div class="info">
        <span class="label">Salesperson</span>
        <span><%= salesperson.getFullname() %></span>
    </div>

    <a href="ManageCar.jsp" class="button">Manage car</a>
    <a href="#" class="button">Payment</a>
</div>

</body>
</html>