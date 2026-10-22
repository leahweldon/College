public class LinkedList {
    private final Node head = new Node();
    private int listCount;

    public void add(int data) {
        Node current = head;
        while (current.getNextNode() != null) {
            current = current.getNextNode();
        }
        current.setNextNode(new Node(data));
        listCount++;
    }

    public void insert(int data, int index) {
        if (index < 1 || index > listCount + 1) return;
        Node current = head;
        for (int i = 1; i < index; i++) current = current.getNextNode();
        current.setNextNode(new Node(data, current.getNextNode()));
        listCount++;
    }

    public Node get(int index) {
        if (index < 1 || index > listCount) return null;
        Node current = head.getNextNode();
        for (int i = 1; i < index; i++) current = current.getNextNode();
        return current;
    }

    public boolean remove(int index) {
        if (index < 1 || index > listCount) return false;
        Node current = head;
        for (int i = 1; i < index; i++) current = current.getNextNode();
        current.setNextNode(current.getNextNode().getNextNode());
        listCount--;
        return true;
    }

    public int size() { return listCount; }
}
