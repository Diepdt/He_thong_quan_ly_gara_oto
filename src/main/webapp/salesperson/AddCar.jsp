<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Thêm xe mới</title>
    <style>
        /* (Giữ nguyên phần CSS của bạn như cũ) */
        body { font-family: Arial, sans-serif; display: flex; justify-content: center; padding-top: 50px; }
        form { border: 1px solid #ccc; padding: 20px; border-radius: 8px; width: 400px; }
        .form-group { margin-bottom: 15px; }
        label { display: inline-block; width: 120px; font-weight: bold; }
        input[type="text"] { width: 250px; padding: 5px; }
        input[readonly] { background-color: #f0f0f0; color: #555; border: 1px solid #ddd; }
        .btn-submit { background-color: #00FFFF; border: none; padding: 10px 20px; cursor: pointer; float: right; margin-top: 10px;}
        .error { color: red; margin-bottom: 10px; text-align: center; }
        .btn-cancel { background-color: #ccc; border: none; padding: 10px 20px; cursor: pointer; text-decoration: none; color: black; font-size: 13.3px; float: right; margin-right: 10px; margin-top: 10px;}
    </style>

    <script>
        function findCustomer() {
            var phone = document.getElementById("phoneNumber").value;
            if(phone.trim().length > 0) {
                // SỬA Ở ĐÂY: Gọi về doAddCar.jsp với action=search
                fetch('doAddCar.jsp?action=search&phoneNumber=' + phone)
                    .then(response => response.json())
                    .then(data => {
                        if(data.found) {
                            document.getElementById("fullname").value = data.fullname;
                            document.getElementById("address").value = data.address;
                            document.getElementById("error-msg").innerHTML = "";
                        } else {
                            document.getElementById("fullname").value = "";
                            document.getElementById("address").value = "";
                            document.getElementById("error-msg").innerHTML = "Khách hàng chưa tồn tại (Hệ thống sẽ báo lỗi khi lưu)!";
                        }
                    })
                    .catch(err => console.error(err));
            }
        }
    </script>
</head>
<body>
<form action="doAddCar.jsp" method="POST">
    <h3 style="text-align: center;">Add Car</h3>

    <div id="error-msg" class="error">
        <%= request.getAttribute("error") != null ? request.getAttribute("error") : "" %>
    </div>

    <div class="form-group">
        <label>Phone number:</label>
        <input type="text" id="phoneNumber" name="phoneNumber" required onblur="findCustomer()"
               value="<%= request.getParameter("phoneNumber") == null ? "" : request.getParameter("phoneNumber") %>">
    </div>

    <div class="form-group">
        <label>Customer Name:</label>
        <input type="text" id="fullname" readonly placeholder="Tự động điền...">
    </div>
    <div class="form-group">
        <label>Address:</label>
        <input type="text" id="address" readonly placeholder="Tự động điền...">
    </div>

    <div class="form-group">
        <label>License plate:</label>
        <input type="text" name="licensePlate" required placeholder="Ví dụ: 30A-123.45">
    </div>

    <div class="form-group">
        <label>Model:</label>
        <input type="text" name="model" required>
    </div>

    <input type="hidden" name="status" value="active">

    <button type="submit" class="btn-submit">Save</button>
    <a href="ManageCar.jsp" class="btn-cancel">Cancel</a>
</form>
</body>
</html>