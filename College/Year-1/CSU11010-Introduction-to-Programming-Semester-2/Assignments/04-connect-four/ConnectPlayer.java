public abstract class ConnectPlayer {
    private final int playerId;

    protected ConnectPlayer(int playerId) {
        if (playerId <= 0) {
            throw new IllegalArgumentException("playerId must be positive");
        }
        this.playerId = playerId;
    }

    public int getPlayerId() {
        return playerId;
    }

    public abstract int playerMove(Connect4Grid2DArray grid);
}
