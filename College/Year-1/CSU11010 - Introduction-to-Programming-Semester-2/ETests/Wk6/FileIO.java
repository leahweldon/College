import java.io.BufferedReader;
import java.io.FileReader;
import java.io.IOException;
import java.util.ArrayList;

public class FileIO {
    private final String filename;

    public FileIO() {
        this("example.txt");
    }

    public FileIO(String filename) {
        this.filename = filename;
    }

    public String[] fileToArray() throws IOException {
        ArrayList<String> words = new ArrayList<String>();

        try (BufferedReader reader = new BufferedReader(new FileReader(filename))) {
            String line;
            while ((line = reader.readLine()) != null) {
                String trimmed = line.trim();
                if (trimmed.isEmpty()) {
                    continue;
                }

                for (String word : trimmed.split("\\s+")) {
                    words.add(word);
                }
            }
        }

        return words.toArray(new String[0]);
    }

    public String findLongestWord() throws IOException {
        String longestWord = "";
        for (String word : fileToArray()) {
            if (word.length() > longestWord.length()) {
                longestWord = word;
            }
        }
        return longestWord;
    }
}
