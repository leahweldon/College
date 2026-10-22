// Encapsulation - correct

public class Student
{
    private int age;

    public boolean setAge(int a)
    {
        if(a>=0 && a<130)
	{
	    age = a;
	    return true;
	}
	return false;
    }

    public int getAge()
    {
	return age;
    }
}