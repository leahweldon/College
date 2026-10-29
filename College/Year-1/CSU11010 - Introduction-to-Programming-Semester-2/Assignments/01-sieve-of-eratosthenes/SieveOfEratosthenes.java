import java.util.Scanner;

/**
 * Sieve of Eratosthenes assignment.
 */
public class SieveOfEratosthenes {

    public static final int LOWEST_VALUE = 2;

    /** Create the sequence 2, 3, ..., n. */
    public static int[] createSequence(int n) {
        if (n < LOWEST_VALUE) {
            throw new IllegalArgumentException("n must be at least 2");
        }

        int[] sequence = new int[n - 1];
        for (int value = LOWEST_VALUE; value <= n; value++) {
            sequence[value - LOWEST_VALUE] = value;
        }
        return sequence;
    }

    /**
     * Cross out multiples of n greater than n by replacing them with 0.
     * The supplied array is updated in place.
     */
    public static void crossOutHigherMultiples(int[] sequence, int n) {
        if (sequence == null) {
            throw new IllegalArgumentException("sequence cannot be null");
        }
        if (n < LOWEST_VALUE || n - LOWEST_VALUE >= sequence.length) {
            throw new IllegalArgumentException("n must identify a value in the sequence");
        }

        for (int multiple = n * 2; multiple <= sequence.length + 1; multiple += n) {
            int index = multiple - LOWEST_VALUE;
            if (index >= 0 && index < sequence.length && sequence[index] != 0) {
                sequence[index] = 0;
            }
        }
    }

    /** Return the sequence 2..n with composite numbers crossed out as 0. */
    public static int[] sieve(int n) {
        int[] sequence = createSequence(n);

        for (int candidate = LOWEST_VALUE; candidate * candidate <= n; candidate++) {
            int index = candidate - LOWEST_VALUE;
            if (sequence[index] != 0) {
                crossOutHigherMultiples(sequence, candidate);
            }
        }
        return sequence;
    }

    /** Render crossed-out values in square brackets. */
    public static String sequenceToString(int[] sequence) {
        if (sequence == null) {
            throw new IllegalArgumentException("sequence cannot be null");
        }

        StringBuilder result = new StringBuilder();
        for (int i = 0; i < sequence.length; i++) {
            if (i > 0) {
                result.append(", ");
            }
            int originalValue = i + LOWEST_VALUE;
            if (sequence[i] == 0) {
                result.append('[').append(originalValue).append(']');
            } else {
                result.append(sequence[i]);
            }
        }
        return result.toString();
    }

    /** Render only values that have not been crossed out. */
    public static String nonCrossedOutSubseqToString(int[] sequence) {
        if (sequence == null) {
            throw new IllegalArgumentException("sequence cannot be null");
        }

        StringBuilder result = new StringBuilder();
        for (int value : sequence) {
            if (value != 0) {
                if (result.length() > 0) {
                    result.append(", ");
                }
                result.append(value);
            }
        }
        return result.toString();
    }

    public static void main(String[] args) {
        Scanner input = new Scanner(System.in);
        Integer n = null;

        while (n == null) {
            System.out.print("Enter int >= 2: ");
            if (!input.hasNextInt()) {
                System.out.println("Error: please enter a whole number.");
                input.nextLine();
                continue;
            }

            int candidate = input.nextInt();
            input.nextLine();
            if (candidate < LOWEST_VALUE) {
                System.out.println("Error: please enter a number >= 2.");
            } else {
                n = candidate;
            }
        }

        int[] original = createSequence(n);
        int[] primes = sieve(n);

        System.out.println(sequenceToString(original));
        System.out.println(sequenceToString(primes));
        System.out.println(nonCrossedOutSubseqToString(primes));

        input.close();
    }
}
