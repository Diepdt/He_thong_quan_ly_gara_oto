package dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DAO {
    // Biến kết nối dùng chung
    public static Connection con;

    public DAO() {
        if (con == null) {
            // 1. Cấu hình thông tin MySQL
            String dbName = "gara_db";
            String dbUser = "root";
            String dbPass = "123456"; // Mật khẩu MySQL của bạn
            String dbUrl = "jdbc:mysql://localhost:3306/" + dbName + "?useSSL=false&allowPublicKeyRetrieval=true";

            try {
                // 2. Load Driver MySQL
                Class.forName("com.mysql.cj.jdbc.Driver");

                // 3. Tạo kết nối
                con = DriverManager.getConnection(dbUrl, dbUser, dbPass);
            } catch (ClassNotFoundException e) {
                e.printStackTrace();
                System.out.println("Lỗi: Không tìm thấy Driver MySQL! Hãy kiểm tra file pom.xml.");
            } catch (SQLException e) {
                e.printStackTrace();
                System.out.println("Lỗi: Không thể kết nối đến MySQL! Kiểm tra lại user/pass/tên db.");
            }
        }
    }

    // Hàm main để chạy thử (Test Connection)
    public static void main(String[] args) {
        new DAO(); // Gọi hàm khởi tạo để kết nối

        if (con != null) {
            System.out.println("---------------------------------");
            System.out.println("✅ KẾT NỐI THÀNH CÔNG VỚI MYSQL!");
            System.out.println("---------------------------------");
        } else {
            System.out.println("---------------------------------");
            System.out.println("❌ KẾT NỐI THẤT BẠI!");
            System.out.println("---------------------------------");
        }
    }
}