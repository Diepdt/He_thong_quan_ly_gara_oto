package model;

import java.util.ArrayList;
import java.util.List;

public class Customer extends User {

    private List<Car> cars = new ArrayList<>();

    public Customer() {
        super();
    }

    // Getter và Setter cho danh sách xe
    public List<Car> getCars() {
        return cars;
    }

    public void setCars(List<Car> cars) {
        this.cars = cars;
    }
}