import java.util.ArrayList;
import java.util.List;
import java.util.Random;

public class C4RandomAIPlayer extends ConnectPlayer {
    private final Random random = new Random();

    public C4RandomAIPlayer(int playerId) {
        super(playerId);
    }

    @Override
    public int playerMove(Connect4Grid2DArray grid) {
        List<Integer> availableColumns = new ArrayList<>();
        for (int column = 0; column < Connect4Grid2DArray.COLUMNS; column++) {
            if (grid.isValidColumn(column)) {
                availableColumns.add(column);
            }
        }

        if (availableColumns.isEmpty()) {
            return -1;
        }

        int column = availableColumns.get(random.nextInt(availableColumns.size()));
        System.out.printf("Computer chooses column %d.%n", column + 1);
        return column;
    }
}
