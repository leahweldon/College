public class ResizableCircle extends Circle implements Resizable {
    public ResizableCircle(double radius) {
        super(radius);
    }

    @Override
    public void resize(int percent) {
        if (percent < 0) {
            throw new IllegalArgumentException("Percent cannot be negative");
        }
        radius *= percent / 100.0;
    }
}
