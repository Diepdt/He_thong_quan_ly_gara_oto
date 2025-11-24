package dao;

import model.User;
import model.Salesperson;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

// Lớp SalespersonDAO [cite: 564, 831]
public class SalespersonDAO extends DAO {

    public SalespersonDAO() {
        super();
    }

    /**
     * Lấy thông tin Salesperson (Nhân viên bán hàng) dựa trên thông tin User.
     * Tương ứng với hàm getSalespersonInfo(user) [cite: 589, 692]
     * @param user Đối tượng User đã được xác thực
     * @return Đối tượng Salesperson đầy đủ thông tin
     */
    public Salesperson getSalesperson(User user) {
        Salesperson salesperson = null;
        // Bảng tblSalesperson sử dụng khóa ngoại/khóa chính là UserId [cite: 546]
        String sql = "SELECT * FROM tblSalesperson WHERE UserId = ?"; //

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, user.getUserId());
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                salesperson = new Salesperson();

                // Set các thuộc tính kế thừa từ User
                salesperson.setUserId(user.getUserId());
                salesperson.setUsername(user.getUsername());
                salesperson.setFullname(user.getFullname());
                salesperson.setAddress(user.getAddress());
                salesperson.setPhoneNumber(user.getPhoneNumber());
                salesperson.setEmail(user.getEmail());

                // Set thuộc tính riêng của Salesperson [cite: 521]
                salesperson.setSalary(rs.getFloat("salary"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return salesperson; // [cite: 590, 696]
    }
}