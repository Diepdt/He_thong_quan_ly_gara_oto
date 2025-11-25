package dao;

import model.User;
import model.Salesperson;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class SalespersonDAO extends DAO {

    public SalespersonDAO() {
        super();
    }

    public Salesperson getSalesperson(User user) {
        Salesperson salesperson = null;
        String sql = "SELECT * FROM tblSalesperson WHERE UserId = ?";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, user.getUserId());
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                salesperson = new Salesperson();

                salesperson.setUserId(user.getUserId());
                salesperson.setUsername(user.getUsername());
                salesperson.setFullname(user.getFullname());
                salesperson.setAddress(user.getAddress());
                salesperson.setPhoneNumber(user.getPhoneNumber());
                salesperson.setEmail(user.getEmail());

                salesperson.setSalary(rs.getFloat("salary"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return salesperson;
    }
}