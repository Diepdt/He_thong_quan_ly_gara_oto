package dao;

import model.Car;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class CarDAO extends DAO {

    public CarDAO() {
        super();
    }

    /**
     * Kiểm tra biển số xe đã tồn tại hay chưa.
     * @return true nếu đã tồn tại, false nếu chưa
     */
    public boolean checkLicensePlate(String licensePlate) {
        boolean exists = false;
        String sql = "SELECT carId FROM tblcar WHERE licensePlate = ?";
        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, licensePlate);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                exists = true;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return exists;
    }

    /**
     * Thêm xe mới vào CSDL.
     * @param car Đối tượng xe cần thêm
     * @param UserId ID của khách hàng sở hữu xe
     */
//    public void addCar(Car car, int UserId) {
//        String sql = "INSERT INTO tblcar (licensePlate, model, status, UserId) VALUES (?, ?, ?, ?)";
//        try (PreparedStatement ps = con.prepareStatement(sql)) {
//            ps.setString(1, car.getLicensePlate());
//            ps.setString(2, car.getModel());
//            ps.setString(3, car.getStatus());
//            ps.setInt(4, UserId); // Gắn xe với khách hàng
//
//            ps.executeUpdate();
//        } catch (Exception e) {
//            e.printStackTrace();
//        }
//    }
    public boolean addCar(Car car, int UserId) {
        String sql = "INSERT INTO tblcar (licensePlate, model, status, UserId) VALUES (?, ?, ?, ?)";
        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, car.getLicensePlate());
            ps.setString(2, car.getModel());
            ps.setString(3, car.getStatus());
            ps.setInt(4, UserId);

            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0; // Trả về true nếu thêm được ít nhất 1 dòng
        } catch (Exception e) {
            e.printStackTrace();
            System.out.println("LỖI SQL KHI THÊM XE: " + e.getMessage()); // In lỗi rõ hơn
            return false; // Trả về false nếu có lỗi
        }
    }
}