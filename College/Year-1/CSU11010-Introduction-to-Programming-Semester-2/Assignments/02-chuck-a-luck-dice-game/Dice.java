public class Dice {
    private final int sides;
    private int topFace;

    public Dice(int n) {
        sides = n > 1 ? n : 2;
        topFace = (int) (Math.random() * sides) + 1;
    }

    public Dice() {
        this(6);
    }

    public int topFace() {
        return topFace;
    }

    public int roll() {
        topFace = (int) (Math.random() * sides) + 1;
        return topFace;
    }

    @Override
    public String toString() {
        return getClass().getName() + "[sides = " + sides + ", topFace = " + topFace + "]";
    }
}
