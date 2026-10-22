
// Creating/Storing a Collection of Objects

public class Rectangle
{
    private double length;
    private double breadth;

    public void setBreadth(double rectBreadth)
    {
        breadth = rectBreadth;
    }

    public void setLength(double rectLength)
    {
        length = rectLength;
    }

    public static void main (String[] args)
    {
        Rectangle[] rectangleArray = new Rectangle[10];
    }
}