// RectangleTest.java:6: error: length has private access in Rectangle
// rect.length = 1.0;

public class RectangleTest
{
    public static void main(String[] args)
    {
	Rectangle rect = new Rectangle();
	rect.length = 1.0;
    }
}