package model;

// Lớp User dựa trên thiết kế lớp thực thể [cite: 504] và CSDL
public class User {
    private int userId;
    private String username;
    private String password;
    private String fullname;
    private String address;
    private String phoneNumber;
    private String email;

    // Constructor rỗng
    public User() {
    }

    // Constructor dùng cho chức năng login [cite: 587]
    public User(String username, String password) {
        this.username = username;
        this.password = password;
    }

    // Getters và Setters
    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getFullname() {
        return fullname;
    }

    public void setFullname(String fullname) {
        this.fullname = fullname;
    }

    public String getAddress() {
        return address;
    }

    public void setAddress(String address) {
        this.address = address;
    }

    public String getPhoneNumber() {
        return phoneNumber;
    }

    public void setPhoneNumber(String phoneNumber) {
        this.phoneNumber = phoneNumber;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }
}