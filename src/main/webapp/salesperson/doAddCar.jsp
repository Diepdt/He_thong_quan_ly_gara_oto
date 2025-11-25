<%@ page import="dao.CustomerDAO" %>
<%@ page import="dao.CarDAO" %>
<%@ page import="model.Customer" %>
<%@ page import="model.Car" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    request.setCharacterEncoding("UTF-8");

    // Xử lý tìm kiếm khách hàng theo sđt
    String action = request.getParameter("action");

    if ("search".equals(action)) {
        response.setContentType("application/json");
        String phoneSearch = request.getParameter("phoneNumber");

        CustomerDAO dao = new CustomerDAO();
        Customer c = dao.getCustomerByPhone(phoneSearch);

        String jsonResponse = "";
        if (c != null) {
            // Tìm thấy khách hàng, trả về JSON thông tin
            jsonResponse = "{" +
                    "\"found\": true," +
                    "\"fullname\": \"" + c.getFullname() + "\"," +
                    "\"address\": \"" + c.getAddress() + "\"" +
                    "}";
        } else {
            // Không tìm thấy
            jsonResponse = "{\"found\": false}";
        }

        out.print(jsonResponse);
        return;
    }

    // xử lý form thêm xe
    String phoneNumber = request.getParameter("phoneNumber");
    String licensePlate = request.getParameter("licensePlate");
    String model = request.getParameter("model");
    String status = request.getParameter("status");

    // Validate dữ liệu trống
    if (phoneNumber == null || licensePlate == null || model == null ||
            phoneNumber.trim().isEmpty() || licensePlate.trim().isEmpty() || model.trim().isEmpty()) {
        request.setAttribute("error", "Vui lòng nhập đầy đủ thông tin!");
        request.getRequestDispatcher("AddCar.jsp").forward(request, response);
        return;
    }

    // Chuẩn hóa biển số
    licensePlate = licensePlate.trim().toUpperCase();

    CustomerDAO customerDAO = new CustomerDAO();
    Customer customer = customerDAO.getCustomerByPhone(phoneNumber);

    if (customer == null) {
        // Trường hợp khách nhập SĐT xong bấm Save luôn mà không để ý thông báo lỗi
        request.setAttribute("error", "Khách hàng không tồn tại! Vui lòng tạo tài khoản khách hàng trước.");
        request.getRequestDispatcher("AddCar.jsp").forward(request, response);
    } else {
        CarDAO carDAO = new CarDAO();

        // Kiểm tra biển số trùng
        if (carDAO.checkLicensePlate(licensePlate)) {
            request.setAttribute("error", "Biển số xe " + licensePlate + " đã tồn tại!");
            request.getRequestDispatcher("AddCar.jsp").forward(request, response);
        } else {
            // Thêm xe
            Car newCar = new Car();
            newCar.setLicensePlate(licensePlate);
            newCar.setModel(model);
            newCar.setStatus(status);

            carDAO.addCar(newCar, customer.getUserId());

//            Thành công
            session.setAttribute("message", "Thêm xe thành công!");
            response.sendRedirect("SalespersonHome.jsp");
        }
    }
%>