
public class Account {
	
	private int a;
	private int b;
	
	public void setData(int c, int d)
	{
		a = c;
		b = d;
	}
	public void showData()
	{
		System.out.println("Value of A = " + a);
		System.out.println("Value of B = " + b);
		
	}

	public static void main(String[] args) {
		Account object1 = new Account();
			object1.setData(2, 3);
			Account object2 = new Account();
			object2.setData(4,  5);
		

	}

}
