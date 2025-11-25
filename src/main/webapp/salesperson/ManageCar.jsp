<%@ page import="dao.CarDAO" %>
<%@ page import="model.Car" %>
<%@ page import="java.util.List" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Manage Car</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            padding: 20px;
            text-align: center;
        }

        h1 { margin-bottom: 20px; text-transform: uppercase; color: #333; }
        h3 { margin-bottom: 10px; color: #333; }

        .btn-style {
            background-color: #00FFFF;
            border: none;
            padding: 10px 20px;
            font-size: 16px;
            cursor: pointer;
            text-decoration: none;
            color: black;
            font-weight: normal;
            display: inline-block;
            margin: 5px;
        }

        .main-actions {
            margin-bottom: 20px;
        }

        .search-container {
            margin-bottom: 20px;
            display: flex;
            justify-content: center;
            gap: 10px;
            align-items: center;
        }

        .search-input {
            padding: 10px;
            width: 300px;
            border: 1px solid #ccc;
            border-radius: 4px;
        }

        table {
            width: 90%;
            margin: 0 auto;
            border-collapse: collapse;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        th, td {
            border: 1px solid #ddd;
            padding: 12px;
            text-align: center;
        }
        th {
            background-color: #f2f2f2;
            font-weight: bold;
        }

        .btn-table {
            padding: 5px 15px;
            font-size: 14px;
        }

        .back-link {
            display: inline-block;
            margin-top: 20px;
            text-decoration: none;
            color: #555;
        }
    </style>
</head>
<body>

<h2>Manage Car</h2>

<div class="main-actions">
    <button class="btn-style" onclick="window.location.href='AddCar.jsp'">Thêm</button>
    <button class="btn-style">Sửa</button>
    <button class="btn-style">Xóa</button>
</div>

<h3>Danh sách xe đã lưu</h3>

<div class="search-container">
    <input type="text" class="search-input" placeholder="Nhập biển số xe để tìm...">
    <button class="btn-style">Tìm kiếm</button>
</div>

<table>
    <thead>
    <tr>
        <th>STT</th>
        <th>Biển số</th>
        <th>Lịch sử sửa chữa</th>
        <th>Trạng thái</th>
        <th>Đặt lịch</th>
    </tr>
    </thead>
    <tbody>
    <%
        CarDAO carDAO = new CarDAO();
        List<Car> listCar = carDAO.getAllCars();
        int stt = 1;

        if (listCar != null && !listCar.isEmpty()) {
            for (Car c : listCar) {
    %>
    <tr>
        <td><%= stt++ %></td>
        <td><%= c.getLicensePlate() %></td>

        <td>
            <button class="btn-style btn-table">Chọn</button>
        </td>

        <td><%= c.getStatus() %></td>

        <td>
            <button class="btn-style btn-table">Chọn</button>
        </td>
    </tr>
    <%
        }
    } else {
    %>
    <tr>
        <td colspan="5" style="color: red;">Chưa có dữ liệu xe nào!</td>
    </tr>
    <%
        }
    %>
    </tbody>
</table>

</body>
</html>