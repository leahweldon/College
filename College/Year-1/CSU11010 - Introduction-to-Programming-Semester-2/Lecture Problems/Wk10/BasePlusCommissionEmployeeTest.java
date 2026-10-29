public class BasePlusCommissionEmployeeTest {
    public static void main(String[] args) {
        BasePlusCommissionEmployee employee = new BasePlusCommissionEmployee(
                "Sample", "Employee", "000-00-0000", 5000, 0.04, 300);
        System.out.println(employee);
        System.out.printf("Earnings: %.2f%n", employee.earnings());
    }
}
