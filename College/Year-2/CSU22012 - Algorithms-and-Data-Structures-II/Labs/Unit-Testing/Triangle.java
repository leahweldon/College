public class Triangle {

    public static TriangleType classify(final int a, final int b, final int c) {
        if (a <= 0 || b <= 0 || c <= 0) {
            return TriangleType.INVALID;
        }

        // Use long arithmetic to avoid overflow when checking triangle inequalities.
        if ((long) a + b <= c || (long) a + c <= b || (long) b + c <= a) {
            return TriangleType.INVALID;
        }

        if (a == b && b == c) {
            return TriangleType.EQUILATERAL;
        }
        if (a == b || a == c || b == c) {
            return TriangleType.ISOSCELES;
        }
        return TriangleType.SCALENE;
    }
}
