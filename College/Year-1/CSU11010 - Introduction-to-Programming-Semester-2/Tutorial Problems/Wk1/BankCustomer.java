public class BankCustomer {
    private int accountNumber;
    private String customerName;
    private String customerAddress;
    private int customerDateOfBirth;

    public int getAccountNumber() {
        return accountNumber;
    }

    public void setAccountNumber(int accountNumber) {
        this.accountNumber = accountNumber;
    }

    public String getCustomerName() {
        return customerName;
    }

    public void setCustomerName(String customerName) {
        this.customerName = customerName;
    }

    public String getCustomerAddress() {
        return customerAddress;
    }

    public void setCustomerAddress(String customerAddress) {
        this.customerAddress = customerAddress;
    }

    public int getCustomerDateOfBirth() {
        return customerDateOfBirth;
    }

    public void setCustomerDateOfBirth(int customerDateOfBirth) {
        this.customerDateOfBirth = customerDateOfBirth;
    }

    public static void main(String[] args) {
        BankCustomer customer = new BankCustomer();
        customer.setAccountNumber(12345);
        customer.setCustomerName("Sample Customer");
        customer.setCustomerAddress("Sample Address");
        customer.setCustomerDateOfBirth(1012000);

        System.out.println("Customer Account Number is " + customer.getAccountNumber());
        System.out.println("Customer Name is " + customer.getCustomerName());
    }
}
