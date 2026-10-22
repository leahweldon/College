public class Wallet {
    private double cash;

    public Wallet() {
        cash = 0.0;
    }

    public void put(double money) {
        if (money > 0.0) {
            cash += money;
        }
    }

    public boolean get(double money) {
        if (money > 0.0 && cash >= money) {
            cash -= money;
            return true;
        }
        return false;
    }

    public double check() {
        return cash;
    }

    @Override
    public String toString() {
        return getClass().getName() + "[cash = " + cash + "]";
    }
}
