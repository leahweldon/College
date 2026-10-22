public class LLTest {
    public static void main(String[] args) {
        LinkedList list = new LinkedList();
        for (int i = 1; i <= 5; i++) list.add(i);
        displayList(list);
        list.insert(10, 3);
        displayList(list);
        list.remove(1);
        list.remove(4);
        displayList(list);
        System.out.println("Node 4: " + list.get(4).getData());
        System.out.println("Size: " + list.size());
    }

    private static void displayList(LinkedList list) {
        for (int i = 1; i <= list.size(); i++) {
            System.out.println(i + " : " + list.get(i).getData());
        }
    }
}
