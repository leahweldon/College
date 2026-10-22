public class CommissionEmployeeTest {
    public static void main(String[] args) {
        CommissionEmployee employee = new CommissionEmployee("Sample", "Employee", "000-00-0000", 10000, 0.06);
        System.out.println(employee);
        System.out.printf("Earnings: %.2f%n", employee.earnings());
    }
}
