import java.util.Scanner;

/**
 * Connect Four assignment.
 */
public class Connect4Game {

    private static ConnectPlayer createPlayer(int playerId, boolean computer, Scanner input) {
        return computer ? new C4RandomAIPlayer(playerId) : new C4HumanPlayer(playerId, input);
    }

    private static void playGame(Scanner input) {
        Connect4Grid2DArray board = new Connect4Grid2DArray();

        System.out.print("Choose mode: singleplayer or multiplayer: ");
        String mode = input.nextLine().trim().toLowerCase();
        boolean singlePlayer = mode.startsWith("s");

        ConnectPlayer player1 = createPlayer(1, false, input);
        ConnectPlayer player2 = createPlayer(2, singlePlayer, input);
        ConnectPlayer current = player1;

        System.out.println(board);

        while (true) {
            int column = current.playerMove(board);
            if (column < 0) {
                System.out.println("No valid moves remain.");
                return;
            }

            board.dropPiece(current, column);
            System.out.println(board);

            if (board.didLastPieceConnect4()) {
                System.out.printf("Player %d wins!%n", board.getWinner());
                return;
            }
            if (board.isGridFull()) {
                System.out.println("The board is full. It's a draw.");
                return;
            }

            current = current == player1 ? player2 : player1;
        }
    }

    public static void main(String[] args) {
        Scanner input = new Scanner(System.in);
        System.out.println("Welcome to Connect Four!");

        while (true) {
            System.out.print("Enter play to start a game or quit to exit: ");
            String command = input.nextLine().trim();
            if (command.equalsIgnoreCase("quit")) {
                break;
            }
            if (command.equalsIgnoreCase("play")) {
                playGame(input);
            } else {
                System.out.println("Please enter play or quit.");
            }
        }

        input.close();
    }
}
