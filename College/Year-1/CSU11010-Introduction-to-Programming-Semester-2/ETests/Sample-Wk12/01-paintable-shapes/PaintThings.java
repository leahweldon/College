public class PaintThings {
    public static void main(String[] args) {
        Paint paint = new Paint(350.0);
        Shape[] shapes = {
            new Rectangle(20, 35),
            new Sphere(15),
            new Cylinder(10, 30)
        };

        for (Shape shape : shapes) {
            System.out.printf("%s area: %.2f; paint required: %.2f%n",
                shape, shape.area(), paint.amount(shape));
        }
    }
}
