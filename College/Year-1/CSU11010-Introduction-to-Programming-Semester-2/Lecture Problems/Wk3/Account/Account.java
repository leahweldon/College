// Instance VAriables
// Output - Name: null

public class Account
{	
    private String name;
	
    public String getName()
    {
        return name;
    }

    public static void main(String[] args)
    {
        Account acc = new Account();
	System.out.println("Name: " + acc.getName());
    }
}