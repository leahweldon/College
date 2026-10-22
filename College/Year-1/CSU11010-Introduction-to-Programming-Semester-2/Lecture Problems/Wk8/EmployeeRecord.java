public class EmployeeRecord {
    private String employeeId;
    private String firstName;
    private String lastName;
    public static String companyName;

    public EmployeeRecord(String employeeId, String firstName, String lastName) {
        this.employeeId = employeeId;
        this.firstName = firstName;
        this.lastName = lastName;
    }

    public String getEmployeeId() { return employeeId; }
    public String getFirstName() { return firstName; }
    public String getLastName() { return lastName; }
}
