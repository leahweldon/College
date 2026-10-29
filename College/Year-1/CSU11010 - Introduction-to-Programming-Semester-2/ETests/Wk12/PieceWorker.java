public class PieceWorker extends Employee {
    private double wagePerPiece;
    private int piecesProduced;

    public PieceWorker(String firstName, String lastName,
            String socialSecurityNumber, double wagePerPiece, int piecesProduced) {
        super(firstName, lastName, socialSecurityNumber);
        setWagePerPiece(wagePerPiece);
        setPiecesProduced(piecesProduced);
    }

    public void setWagePerPiece(double wagePerPiece) {
        if (wagePerPiece < 0.0) {
            throw new IllegalArgumentException("Wage per piece must be >= 0.0");
        }
        this.wagePerPiece = wagePerPiece;
    }

    public double getWagePerPiece() {
        return wagePerPiece;
    }

    public void setPiecesProduced(int piecesProduced) {
        if (piecesProduced < 0) {
            throw new IllegalArgumentException("Pieces produced must be >= 0");
        }
        this.piecesProduced = piecesProduced;
    }

    public int getPiecesProduced() {
        return piecesProduced;
    }

    @Override
    public double earnings() {
        return getWagePerPiece() * getPiecesProduced();
    }

    @Override
    public String toString() {
        return String.format("piece worker: %s%n%s: $%,.2f; %s: %d",
            super.toString(), "wage per piece", getWagePerPiece(),
            "pieces produced", getPiecesProduced());
    }
}
