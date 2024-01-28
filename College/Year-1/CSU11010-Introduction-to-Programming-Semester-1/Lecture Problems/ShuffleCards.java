/*Write code to initialise and shuffle a deck of cards, where
		each card is represented just by its value (not its suit).
		*/

import java.util.Random;

public class DeckOfCards {
    private static void randomiseOrder(int[] deck) {
        Random rand = new Random();
        for (int i = deck.length - 1; i > 0; i--) {
            int index = rand.nextInt(i + 1);
            // Simple swap
            int a = deck[index];
            deck[index] = deck[i];
            deck[i] = a;
        }
    }

    public static void main(String[] args) {
        final String[] CARD_TYPES = { "2", "3", "4", "5", "6", "7", "8", "9", "10", "Jack", "Queen", "King", "Ace" };
        final int NUMBER_OF_CARD_TYPES = CARD_TYPES.length;
        final int SUITS_IN_DECK = 4;
        final int CARDS_IN_DECK = NUMBER_OF_CARD_TYPES * SUITS_IN_DECK;
        int[] deck = new int[CARDS_IN_DECK];

        for (int card = 0; card < CARDS_IN_DECK; card++) {
            deck[card] = card % NUMBER_OF_CARD_TYPES;
        }

        randomiseOrder(deck);

        // Optional: Print out the shuffled deck to verify
        for (int card : deck) {
            System.out.println(CARD_TYPES[card]);
        }
    }
}
