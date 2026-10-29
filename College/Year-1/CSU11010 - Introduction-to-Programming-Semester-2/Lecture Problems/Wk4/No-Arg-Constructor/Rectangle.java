// Default Constructor

public class Rectangle
{
    private int length;
    private int breadth;

    Rectangle()
    {
	length = 20;
	breadth = 10;
    }

    public static void main(String[] args)
    {
        Rectangle r1 = new Rectangle();
        System.out.println("Length of Rectangle : " + r1.length);
        System.out.println("Breadth of Rectangle : " + r1.breadth);
    }
}