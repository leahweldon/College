public class CommissionEmployee {
    protected final String firstName;
    protected final String lastName;
    protected final String socialSecurityNumber;
    protected double grossSales;
    protected double commissionRate;

    public CommissionEmployee(String firstName, String lastName, String socialSecurityNumber,
                              double grossSales, double commissionRate) {
        if (grossSales < 0) throw new IllegalArgumentException("Gross sales must be non-negative");
        if (commissionRate <= 0 || commissionRate >= 1) throw new IllegalArgumentException("Invalid commission rate");
        this.firstName = firstName;
        this.lastName = lastName;
        this.socialSecurityNumber = socialSecurityNumber;
        this.grossSales = grossSales;
        this.commissionRate = commissionRate;
    }

    public String getFirstName() { return firstName; }
    public String getLastName() { return lastName; }
    public String getSocialSecurityNumber() { return socialSecurityNumber; }
    public double getGrossSales() { return grossSales; }
    public void setGrossSales(double grossSales) { this.grossSales = grossSales; }
    public double getCommissionRate() { return commissionRate; }
    public void setCommissionRate(double commissionRate) { this.commissionRate = commissionRate; }
    public double earnings() { return commissionRate * grossSales; }

    @Override
    public String toString() {
        return String.format("commission employee: %s %s%nssn: %s%ngross sales: %.2f%ncommission rate: %.2f",
                firstName, lastName, socialSecurityNumber, grossSales, commissionRate);
    }
}
