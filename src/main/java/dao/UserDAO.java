package dao;

import model.User;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class UserDAO extends DAO {

    public UserDAO() {
        super();
    }

    public User checkLogin(User user) {
        User loggedInUser = null;
        String sql = "SELECT * FROM tblUser WHERE username = ? AND password = ?";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, user.getUsername());
            ps.setString(2, user.getPassword());

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                loggedInUser = new User();
                loggedInUser.setUserId(rs.getInt("userId"));
                loggedInUser.setUsername(rs.getString("username"));
                loggedInUser.setPassword(rs.getString("password"));
                loggedInUser.setFullname(rs.getString("fullname"));
                loggedInUser.setAddress(rs.getString("address"));
                loggedInUser.setPhoneNumber(rs.getString("phoneNumber"));
                loggedInUser.setEmail(rs.getString("email"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return loggedInUser;
    }
}