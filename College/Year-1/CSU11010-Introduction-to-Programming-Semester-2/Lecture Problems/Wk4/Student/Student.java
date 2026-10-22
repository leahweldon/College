public class Student
{
    private String name;

    public Student(String s)
    {
        name = s;
    }
  
    public Student()
    {
        name = "Unknown";
    }
	
    public void printName()
    {
	 System.out.println(name);
    }
}