package model;

public class Salesperson extends User {

    private float salary;

    public Salesperson() {
        super();
    }

    public float getSalary() {
        return salary;
    }

    public void setSalary(float salary) {
        this.salary = salary;
    }
}