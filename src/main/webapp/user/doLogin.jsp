<%@ page import="model.User" %>
<%@ page import="model.Salesperson" %>
<%@ page import="model.Customer" %>
<%@ page import="dao.UserDAO" %>
<%@ page import="dao.SalespersonDAO" %>
<%@ page import="dao.CustomerDAO" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    String username = request.getParameter("username");
    String password = request.getParameter("password");

    User user = new User(username, password);
    UserDAO userDAO = new UserDAO();
    User loggedInUser = userDAO.checkLogin(user);

    if (loggedInUser != null) {
        session.setAttribute("user", loggedInUser);

        // 1. Kiểm tra xem có phải Salesperson không?
        SalespersonDAO salespersonDAO = new SalespersonDAO();
        Salesperson salesperson = salespersonDAO.getSalesperson(loggedInUser);

        if (salesperson != null) {
            session.setAttribute("salesperson", salesperson);
            response.sendRedirect(request.getContextPath() + "/salesperson/SalespersonHome.jsp");
        }
        else {
            // 2. Nếu KHÔNG phải Salesperson, kiểm tra xem có phải Customer không?
            CustomerDAO customerDAO = new CustomerDAO();
            Customer customer = customerDAO.getCustomer(loggedInUser);

            if (customer != null) {
                session.setAttribute("customer", customer);
                response.sendRedirect(request.getContextPath() + "/customer/CustomerHome.jsp");
            } else {
                // 3. Tài khoản tồn tại nhưng không thuộc nhóm nào (Admin hoặc lỗi dữ liệu)
                request.setAttribute("error", "Tài khoản không có quyền truy cập.");
                request.getRequestDispatcher("/user/Login.jsp").forward(request, response);
            }
        }

    } else {
        request.setAttribute("error", "Tên đăng nhập hoặc mật khẩu không đúng.");
        request.getRequestDispatcher("/user/Login.jsp").forward(request, response);
    }
%>