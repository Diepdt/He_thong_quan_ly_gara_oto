package dao;

import model.User;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

// Lớp UserDAO [cite: 564, 831]
public class UserDAO extends DAO {

    public UserDAO() {
        super();
    }

    /**
     * Kiểm tra thông tin đăng nhập của người dùng.
     * Tương ứng với hàm checkLogin(user) [cite: 583, 686]
     * @param user Đối tượng user chứa username và password
     * @return Đối tượng User đầy đủ thông tin nếu đăng nhập thành công, ngược lại trả về null
     */
    public User checkLogin(User user) {
        User loggedInUser = null;
        String sql = "SELECT * FROM tblUser WHERE username = ? AND password = ?"; //

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, user.getUsername());
            ps.setString(2, user.getPassword());

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                loggedInUser = new User();
                loggedInUser.setUserId(rs.getInt("userId"));
                loggedInUser.setUsername(rs.getString("username"));
                loggedInUser.setPassword(rs.getString("password")); // Không nên làm điều này trong thực tế
                loggedInUser.setFullname(rs.getString("fullname"));
                loggedInUser.setAddress(rs.getString("address"));
                loggedInUser.setPhoneNumber(rs.getString("phoneNumber"));
                loggedInUser.setEmail(rs.getString("email"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return loggedInUser; // [cite: 584, 690]
    }
}