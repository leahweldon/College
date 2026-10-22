public class BasePlusCommissionEmployeeExtends extends CommissionEmployee {
    private double baseSalary;

    public BasePlusCommissionEmployeeExtends(String firstName, String lastName, String socialSecurityNumber,
                                             double grossSales, double commissionRate, double baseSalary) {
        super(firstName, lastName, socialSecurityNumber, grossSales, commissionRate);
        this.baseSalary = baseSalary;
    }

    @Override
    public double earnings() {
        return baseSalary + commissionRate * grossSales;
    }
}
