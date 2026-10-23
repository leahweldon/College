import static org.junit.Assert.assertEquals;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;
import org.junit.Test;

/** Additional regression tests for the archived Quick Sort lab. */
public class QuickSortTest {
    private void verify(Integer... input) {
        List<Integer> actual = new ArrayList<>(Arrays.asList(input));
        List<Integer> expected = new ArrayList<>(actual);
        Collections.sort(expected);
        assertEquals(expected, QuickSort.sort(actual));
    }

    @Test public void emptyList() { verify(); }
    @Test public void oneValue() { verify(7); }
    @Test public void sortedInput() { verify(-1, 0, 2, 8); }
    @Test public void reverseSortedInput() { verify(8, 2, 0, -1); }
    @Test public void duplicateValues() { verify(3, 3, 1, 3, 2, 1); }
    @Test public void allEqual() { verify(5, 5, 5, 5, 5); }
    @Test public void negativeValues() { verify(-9, -3, -10, -3, 0); }
    @Test public void insertionSortComparison() {
        List<Integer> input = new ArrayList<>(Arrays.asList(8, 1, 4, 3, 2));
        assertEquals(InsertionSort.sort(new ArrayList<>(input)), QuickSort.sort(input));
    }
}
