public class StackTest {
    public static void main(String[] args) {
        Stack stack = new Stack();
        for (int i = 1; i <= 10; i++) {
            stack.push(i);
        }

        stack.printStack();
        System.out.println("Pop: " + stack.pop());
        System.out.println("Peek: " + stack.peek());
        System.out.println("Search 5: " + stack.search(5));
        System.out.println("Move 5: " + stack.move(5));
        stack.printStack();
    }
}
