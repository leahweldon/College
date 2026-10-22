public class Rectangle implements Shape
{  
   // Private member variables
   private double length;
   private double width;

   // Constructor
   public Rectangle(double length, double width)
   {
      this.length = length;
      this.width = width;
   }

   @Override
   public String toString()
   {
      return "Rectangle[length=" + length + ",width=" + width + "]";
   }

   // Need to implement all the abstract methods defined in the interface
   @Override
   public double getArea()
   {
      return length * width;
   }
}
