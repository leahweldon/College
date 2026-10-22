public class Paint {
    private final double coverage;

    public Paint(double coverage) {
        if (coverage <= 0) {
            throw new IllegalArgumentException("Coverage must be greater than zero");
        }
        this.coverage = coverage;
    }

    public double amount(Shape shape) {
        return shape.area() / coverage;
    }
}
