// Parameterized Constructor

public class Rectangle
{
    private int length;
    private int breadth;

    Rectangle(int len, int bre)
    {
	length = len;
	breadth = bre;
    }

    public static void main(String[] args)
    {
        Rectangle r1 = new Rectangle(20, 10);
    }
}