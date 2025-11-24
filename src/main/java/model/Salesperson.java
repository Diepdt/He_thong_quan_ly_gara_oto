package model;

// Lớp Salesperson kế thừa từ User [cite: 501, 565]
public class Salesperson extends User {

    private float salary;
    // Thuộc tính salespersonId được kế thừa từ userId [cite: 501]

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