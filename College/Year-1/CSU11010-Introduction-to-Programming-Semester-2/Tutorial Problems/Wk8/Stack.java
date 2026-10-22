import java.util.ArrayList;

public class Stack {
    private final ArrayList<Integer> elements = new ArrayList<>();

    public void push(int element) {
        elements.add(element);
    }

    public int pop() {
        if (elements.isEmpty()) {
            return -1;
        }
        return elements.remove(elements.size() - 1);
    }

    public int peek() {
        return elements.isEmpty() ? -1 : elements.get(elements.size() - 1);
    }

    public int search(int element) {
        for (int i = elements.size() - 1, position = 1; i >= 0; i--, position++) {
            if (elements.get(i) == element) {
                return position;
            }
        }
        return -1;
    }

    public boolean move(int element) {
        for (int i = elements.size() - 1; i >= 0; i--) {
            if (elements.get(i) == element) {
                elements.remove(i);
                elements.add(element);
                return true;
            }
        }
        return false;
    }

    public void printStack() {
        System.out.println(elements);
    }
}
