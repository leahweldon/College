import java.util.Scanner;

public class C4HumanPlayer extends ConnectPlayer {
    private final Scanner scanner;

    public C4HumanPlayer(int playerId, Scanner scanner) {
        super(playerId);
        this.scanner = scanner;
    }

    @Override
    public int playerMove(Connect4Grid2DArray grid) {
        while (true) {
            System.out.printf("Player %d, choose a column (1-7): ", getPlayerId());
            String line = scanner.nextLine().trim();
            try {
                int column = Integer.parseInt(line) - 1;
                if (grid.isValidColumn(column)) {
                    return column;
                }
            } catch (NumberFormatException ignored) {
                // Fall through to the error message below.
            }
            System.out.println("Invalid column. Please choose a non-full column from 1 to 7.");
        }
    }
}
