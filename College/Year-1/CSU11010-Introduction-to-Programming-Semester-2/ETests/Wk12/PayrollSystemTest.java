public class PayrollSystemTest {
    public static void main(String[] args) {
        Employee[] employees = {
            new SalariedEmployee("John", "Smith", "111-11-1111", 800.00),
            new HourlyEmployee("Karen", "Price", "222-22-2222", 16.75, 40),
            new CommissionEmployee("Sue", "Jones", "333-33-3333", 10000, 0.06),
            new BasePlusCommissionEmployee("Bob", "Lewis", "444-44-4444", 5000, 0.04, 300),
            new PieceWorker("Rick", "Bridges", "555-55-5555", 2.25, 400)
        };

        for (Employee employee : employees) {
            System.out.println(employee);
            System.out.printf("earned $%,.2f%n%n", employee.earnings());
        }
    }
}
