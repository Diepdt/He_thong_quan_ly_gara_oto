<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>ManageCar</title>
    <style>
        body { font-family: Arial, sans-serif; text-align: center; padding: 20px; }
        .menu-box { width: 300px; margin: 0 auto; border: 1px solid #ccc; padding: 20px; border-radius: 8px; }
        .btn {
            display: block;
            width: 100%;
            padding: 10px 0;
            margin: 10px 0;
            background-color: #00FFFF;
            text-decoration: none;
            color: black;
            border: 1px solid #00cccc;
            cursor: pointer;
            font-size: 16px;
            box-sizing: border-box;
            text-align: center;
        }
        .success { color: green; font-weight: bold; margin-bottom: 10px; }
    </style>
</head>
<body>

<div class="menu-box">
    <h3>Manage Car</h3>
    <a href="AddCar.jsp" class="btn">Add car</a>
    <a href="#" class="btn">Update car</a>
    <a href="#" class="btn">Delete car</a>
</div>
</body>
</html>