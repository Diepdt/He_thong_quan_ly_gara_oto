package model;

public class Car {
    private int carId;
    private String licensePlate;
    private String model;
    private String status; // Ví dụ: "Đang sửa", "Đang sử dụng"

    public Car() {
    }

    public Car(String licensePlate, String model, String status) {
        this.licensePlate = licensePlate;
        this.model = model;
        this.status = status;
    }

    // Các getter và setter
    public int getCarId() { return carId; }
    public void setCarId(int carId) { this.carId = carId; }

    public String getLicensePlate() { return licensePlate; }
    public void setLicensePlate(String licensePlate) { this.licensePlate = licensePlate; }

    public String getModel() { return model; }
    public void setModel(String model) { this.model = model; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
}