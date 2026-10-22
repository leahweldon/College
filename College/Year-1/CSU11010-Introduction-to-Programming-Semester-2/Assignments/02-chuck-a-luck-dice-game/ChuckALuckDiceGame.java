import java.util.Locale;
import java.util.Scanner;

/**
 * Chuck-a-Luck dice game assignment.
 */
public class ChuckALuckDiceGame {

    private static final Scanner INPUT = new Scanner(System.in);

    private static double readPositiveAmount(String prompt) {
        while (true) {
            System.out.print(prompt);
            if (!INPUT.hasNextDouble()) {
                System.out.println("Error: please enter a number.");
                INPUT.nextLine();
                continue;
            }

            double amount = INPUT.nextDouble();
            INPUT.nextLine();
            if (amount <= 0) {
                System.out.println("Error: amount must be greater than zero.");
                continue;
            }
            return amount;
        }
    }

    private static boolean isValidBetType(String betType) {
        return betType.equals("triple")
                || betType.equals("field")
                || betType.equals("high")
                || betType.equals("low");
    }

    /** Resolve one bet and update the supplied wallet. */
    public static void resolveBet(String betType, Wallet wallet) {
        String normalizedBet = betType.toLowerCase(Locale.ROOT);
        if (!isValidBetType(normalizedBet)) {
            System.out.println("Unknown bet type.");
            return;
        }

        double bet;
        while (true) {
            System.out.printf("You currently have €%.2f.%n", wallet.check());
            bet = readPositiveAmount("How much money would you like to bet? ");
            if (bet <= wallet.check()) {
                break;
            }
            System.out.println("Error: your bet cannot exceed the cash in your wallet.");
        }

        Dice d1 = new Dice();
        Dice d2 = new Dice();
        Dice d3 = new Dice();

        int r1 = d1.roll();
        int r2 = d2.roll();
        int r3 = d3.roll();
        int total = r1 + r2 + r3;

        boolean triple = r1 == r2 && r2 == r3 && r1 != 1 && r1 != 6;
        boolean won;

        switch (normalizedBet) {
            case "triple":
                won = triple;
                break;
            case "field":
                won = total < 8 || total > 12;
                break;
            case "high":
                won = total > 10 && !triple;
                break;
            case "low":
                won = total < 11 && !triple;
                break;
            default:
                won = false;
        }

        wallet.get(bet);
        System.out.printf("Rolled %d, %d, %d (total %d).%n", r1, r2, r3, total);

        if (won) {
            // Return the stake plus winnings: 30:1 for Triple, 1:1 otherwise.
            double returned = normalizedBet.equals("triple") ? bet * 31.0 : bet * 2.0;
            wallet.put(returned);
            System.out.printf("You won! Wallet balance: €%.2f%n", wallet.check());
        } else {
            System.out.printf("You lost. Wallet balance: €%.2f%n", wallet.check());
        }
    }

    public static void main(String[] args) {
        System.out.println("Let's play Chuck-a-Luck!");

        double startingCash = readPositiveAmount("How much cash do you have? €");
        Wallet wallet = new Wallet();
        wallet.put(startingCash);
        int numberOfBets = 0;

        while (wallet.check() > 0) {
            System.out.print("Choose Triple, Field, High or Low (or quit): ");
            String betType = INPUT.nextLine().trim().toLowerCase(Locale.ROOT);

            if (betType.equals("quit")) {
                break;
            }
            if (!isValidBetType(betType)) {
                System.out.println("Error: please choose Triple, Field, High, Low or quit.");
                continue;
            }

            resolveBet(betType, wallet);
            numberOfBets++;
        }

        System.out.printf(
                "Game over. You started with €%.2f and finished with €%.2f after %d bet%s.%n",
                startingCash,
                wallet.check(),
                numberOfBets,
                numberOfBets == 1 ? "" : "s");
    }
}
