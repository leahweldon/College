import java.io.IOException;
import java.util.Arrays;

public class FileIOTest {
    public static void main(String[] args) {
        FileIO fileIO = new FileIO();

        try {
            String[] words = fileIO.fileToArray();
            System.out.println("File contents: " + Arrays.toString(words));
            System.out.println("Longest word: " + fileIO.findLongestWord());
        } catch (IOException e) {
            System.out.println("Unable to read the file: " + e.getMessage());
        }
    }
}
