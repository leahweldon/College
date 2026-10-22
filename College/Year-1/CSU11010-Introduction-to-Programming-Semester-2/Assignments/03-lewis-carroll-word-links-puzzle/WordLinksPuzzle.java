import java.io.BufferedReader;
import java.io.FileReader;
import java.io.IOException;
import java.util.Arrays;
import java.util.Scanner;

/**
 * Lewis Carroll Word-Links puzzle assignment.
 */
public class WordLinksPuzzle {

    private static String[] dictionary = new String[0];

    public static String[] readDictionary() throws IOException {
        try (BufferedReader reader = new BufferedReader(new FileReader("words.txt"))) {
            String[] words = reader.lines()
                    .map(String::trim)
                    .filter(word -> !word.isEmpty())
                    .toArray(String[]::new);
            Arrays.sort(words);
            return words;
        }
    }

    public static String[] readWordList(String input) {
        if (input == null || input.trim().isEmpty()) {
            return new String[0];
        }
        return Arrays.stream(input.split("\\s*,\\s*"))
                .map(String::trim)
                .filter(word -> !word.isEmpty())
                .toArray(String[]::new);
    }

    public static boolean isUniqueList(String[] wordChain) {
        if (wordChain == null) {
            return false;
        }
        for (int i = 0; i < wordChain.length; i++) {
            for (int j = i + 1; j < wordChain.length; j++) {
                if (wordChain[i].equals(wordChain[j])) {
                    return false;
                }
            }
        }
        return true;
    }

    public static boolean isEnglishWord(String word) {
        return word != null && Arrays.binarySearch(dictionary, word) >= 0;
    }

    public static boolean isDifferentByOne(String first, String second) {
        if (first == null || second == null || first.length() != second.length()) {
            return false;
        }

        int differences = 0;
        for (int i = 0; i < first.length(); i++) {
            if (first.charAt(i) != second.charAt(i)) {
                differences++;
                if (differences > 1) {
                    return false;
                }
            }
        }
        return differences == 1;
    }

    public static boolean isWordChain(String[] wordChain) {
        if (wordChain == null || wordChain.length == 0 || !isUniqueList(wordChain)) {
            return false;
        }

        for (String word : wordChain) {
            if (!isEnglishWord(word)) {
                return false;
            }
        }

        for (int i = 1; i < wordChain.length; i++) {
            if (!isDifferentByOne(wordChain[i - 1], wordChain[i])) {
                return false;
            }
        }
        return true;
    }

    public static void main(String[] args) {
        try {
            dictionary = readDictionary();
        } catch (IOException e) {
            System.err.println("Could not read words.txt: " + e.getMessage());
            return;
        }

        Scanner input = new Scanner(System.in);
        while (true) {
            System.out.print("Enter a comma separated list of words (or an empty list to quit): ");
            String line = input.nextLine();
            if (line.trim().isEmpty()) {
                break;
            }

            String[] words = readWordList(line);
            if (isWordChain(words)) {
                System.out.println("Valid chain of words from Lewis Carroll's word-links game.");
            } else {
                System.out.println("Not a valid chain of words from Lewis Carroll's word-links game.");
            }
        }
        input.close();
    }
}
