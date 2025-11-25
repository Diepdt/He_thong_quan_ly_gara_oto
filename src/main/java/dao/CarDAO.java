package dao;

import model.Car;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class CarDAO extends DAO {

    public CarDAO() {
        super();
    }

    // Kiểm tra biển số xe đã tồn tại hay chưa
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

    public boolean addCar(Car car, int UserId) {
        String sql = "INSERT INTO tblcar (licensePlate, model, status, UserId) VALUES (?, ?, ?, ?)";
        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, car.getLicensePlate());
            ps.setString(2, car.getModel());
            ps.setString(3, car.getStatus());
            ps.setInt(4, UserId);

            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;
        } catch (Exception e) {
            e.printStackTrace();
            System.out.println("LỖI SQL KHI THÊM XE: " + e.getMessage());
            return false;
        }
    }
    // Lấy danh sách xe
    public List<Car> getAllCars() {
        List<Car> list = new ArrayList<>();
        String sql = "SELECT * FROM tblcar";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Car c = new Car();
                c.setCarId(rs.getInt("carId"));
                c.setLicensePlate(rs.getString("licensePlate"));
                c.setModel(rs.getString("model"));
                c.setStatus(rs.getString("status"));

                list.add(c);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
}