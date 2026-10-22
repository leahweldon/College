public class Scooter extends Bike {
    @Override
    void run() {
        System.out.println("Running safely at 60km");
    }

    public static void main(String[] args) {
        Bike bike = new Scooter();
        bike.run();
    }
}
