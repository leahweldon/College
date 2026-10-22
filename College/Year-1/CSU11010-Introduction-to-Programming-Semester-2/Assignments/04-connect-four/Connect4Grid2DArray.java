public class Connect4Grid2DArray implements Connect4Grid {
    public static final int ROWS = 6;
    public static final int COLUMNS = 7;
    private static final int EMPTY = 0;

    private final int[][] grid = new int[ROWS][COLUMNS];
    private int lastRow = -1;
    private int lastColumn = -1;
    private int winner = EMPTY;

    public Connect4Grid2DArray() {
        emptyGrid();
    }

    @Override
    public void emptyGrid() {
        for (int row = 0; row < ROWS; row++) {
            for (int column = 0; column < COLUMNS; column++) {
                grid[row][column] = EMPTY;
            }
        }
        lastRow = -1;
        lastColumn = -1;
        winner = EMPTY;
    }

    @Override
    public String toString() {
        StringBuilder output = new StringBuilder();
        output.append(" 1 2 3 4 5 6 7\n");
        for (int row = 0; row < ROWS; row++) {
            output.append('|');
            for (int column = 0; column < COLUMNS; column++) {
                int value = grid[row][column];
                char symbol = value == EMPTY ? ' ' : (value == 1 ? 'X' : 'O');
                output.append(symbol).append('|');
            }
            output.append('\n');
        }
        return output.toString();
    }

    @Override
    public boolean isValidColumn(int column) {
        return column >= 0 && column < COLUMNS && !isColumnFull(column);
    }

    @Override
    public boolean isColumnFull(int column) {
        if (column < 0 || column >= COLUMNS) {
            return true;
        }
        return grid[0][column] != EMPTY;
    }

    @Override
    public void dropPiece(ConnectPlayer player, int column) {
        if (player == null || !isValidColumn(column)) {
            throw new IllegalArgumentException("Invalid player or column");
        }

        for (int row = ROWS - 1; row >= 0; row--) {
            if (grid[row][column] == EMPTY) {
                grid[row][column] = player.getPlayerId();
                lastRow = row;
                lastColumn = column;
                return;
            }
        }
    }

    private int countDirection(int rowStep, int columnStep, int playerId) {
        int count = 0;
        int row = lastRow + rowStep;
        int column = lastColumn + columnStep;

        while (row >= 0 && row < ROWS
                && column >= 0 && column < COLUMNS
                && grid[row][column] == playerId) {
            count++;
            row += rowStep;
            column += columnStep;
        }
        return count;
    }

    @Override
    public boolean didLastPieceConnect4() {
        if (lastRow < 0 || lastColumn < 0) {
            return false;
        }

        int playerId = grid[lastRow][lastColumn];
        int[][] directions = {
                {0, 1},
                {1, 0},
                {1, 1},
                {1, -1}
        };

        for (int[] direction : directions) {
            int connected = 1
                    + countDirection(direction[0], direction[1], playerId)
                    + countDirection(-direction[0], -direction[1], playerId);
            if (connected >= 4) {
                winner = playerId;
                return true;
            }
        }
        return false;
    }

    @Override
    public boolean isGridFull() {
        for (int column = 0; column < COLUMNS; column++) {
            if (!isColumnFull(column)) {
                return false;
            }
        }
        return true;
    }

    public int getWinner() {
        return winner;
    }
}
