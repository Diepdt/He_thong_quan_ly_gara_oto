package dao;

import model.Customer;
import model.User;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class CustomerDAO extends DAO {

    public CustomerDAO() {
        super();
    }

    // Kiểm tra xem User đã đăng nhập có phải là Customer không
    public Customer getCustomer(User user) {
        Customer customer = null;
        String sql = "SELECT * FROM tblcustomer WHERE userId = ?";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, user.getUserId());
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                customer = new Customer();

                customer.setUserId(user.getUserId());
                customer.setUsername(user.getUsername());
                customer.setFullname(user.getFullname());
                customer.setAddress(user.getAddress());
                customer.setPhoneNumber(user.getPhoneNumber());
                customer.setEmail(user.getEmail());
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return customer;
    }

    // Tìm khách hàng dựa trên số điện thoại
    public Customer getCustomerByPhone(String phoneNumber) {
        Customer customer = null;
        String sql = "SELECT * FROM tbluser u JOIN tblcustomer c ON u.userId = c.userId WHERE u.phoneNumber = ?";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, phoneNumber);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                customer = new Customer();
                customer.setUserId(rs.getInt("userId"));
                customer.setUsername(rs.getString("username"));
                customer.setFullname(rs.getString("fullname"));
                customer.setAddress(rs.getString("address"));
                customer.setPhoneNumber(rs.getString("phoneNumber"));
                customer.setEmail(rs.getString("email"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return customer;
    }
}