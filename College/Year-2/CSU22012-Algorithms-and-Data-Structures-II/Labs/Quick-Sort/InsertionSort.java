
import java.util.ArrayList;
import java.util.List;
import java.util.Random;

public class InsertionSort {

    static List<Integer> sort(List<Integer> nums) {
        for (int i = 1; i < nums.size(); i++) {
            int value = nums.get(i);
            int j = i - 1;
            while (j >= 0 && nums.get(j) > value) {
                nums.set(j + 1, nums.get(j));
                j = j - 1;
            }
            nums.set(j + 1, value);
        }
        return nums;
    }

    static List<Integer> generateRandomArray(int n) {
        ArrayList<Integer> list = new ArrayList<Integer>(n);
        Random random = new Random();

        for (int i = 0; i < n; i++) {
            list.add(random.nextInt(1000));
        }
        return list;
    }

    public static void main(String args[])
    {
        for (int i = 100; i <= 20000000; i=i*5) {
            for (int j = 0; j < 5; j++) {
                List<Integer> nums = generateRandomArray(i);
                long startTime = System.nanoTime();
                InsertionSort.sort(nums);
                long endTime = System.nanoTime();
                System.out.println(i+","+((endTime - startTime)/1000000));
            }
        }
    }
}