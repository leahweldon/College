package csu22011_a2;

import java.util.Iterator;
import java.util.ListIterator;
import java.util.NoSuchElementException;

// -------------------------------------------------------------------------
/**
 *  This class contains the methods of Doubly Linked List.
 *
 *  @author Leah Weldon
 *  @version 11/10/22 v2
 */


/**
 * Class DoublyLinkedList: implements a *generic* Doubly Linked List.
 * @param <T> This is a type parameter. T is used as a class name in the
 * definition of this class.
 *
 * When creating a new DoublyLinkedList, T should be instantiated with an
 * actual class name that extends the class Comparable.
 * Such classes include String and Integer.
 *
 * For example to create a new DoublyLinkedList class containing String data: 
 *    DoublyLinkedList<String> myStringList = new DoublyLinkedList<String>();
 *
 * The class offers a toString() method which returns a comma-separated sting of
 * all elements in the data structure.
 * 
 * This is a bare minimum class you would need to completely implement.
 * You can add additional methods to support your code. Each method will need
 * to be tested by your jUnit tests -- for simplicity in jUnit testing
 * introduce only public methods.
 */
class DoublyLinkedList<T extends Comparable<T>>
{

    /**
     * private class DLLNode: implements a *generic* Doubly Linked List node.
     */
    private class DLLNode
    {
        public final T data; // this field should never be updated. It gets its
                             // value once from the constructor DLLNode.
        public DLLNode next;
        public DLLNode prev;
    
        /**
         * Constructor
         * @param theData : data of type T, to be stored in the node
         * @param prevNode : the previous Node in the Doubly Linked List
         * @param nextNode : the next Node in the Doubly Linked List
         * @return DLLNode
         */
        public DLLNode(T theData, DLLNode prevNode, DLLNode nextNode) 
        {
          data = theData;
          prev = prevNode;
          next = nextNode;
        }
    }

    // Fields head and tail point to the first and last nodes of the list.
    private DLLNode head, tail;

    /**
     * Constructor of an empty DLL
     * @return DoublyLinkedList
     */
    public DoublyLinkedList() 
    {
      head = null;
      tail = null;
    }

    /**
     * Tests if the doubly linked list is empty
     * @return true if list is empty, and false otherwise
     *
     * Worst-case asymptotic running time cost: Theta(1)
     *
     * Justification:
     * For this method it only contains one constant time operation with an if statement and the method doesn't depend on the input. 
     * Hence it has a Theta(1) runtime.
     */
    public boolean isEmpty()
    {
      if (head == null)
      {
    	  return true;
      }
      return false;
    }

    /**
     * Inserts an element in the doubly linked list
     * @param pos : The integer location at which the new data should be
     *      inserted in the list. We assume that the first position in the list
     *      is 0 (zero). If pos is less than 0 then add to the head of the list.
     *      If pos is greater or equal to the size of the list then add the
     *      element at the end of the list.
     * @param data : The new data of class T that needs to be added to the list
     * @return none
     *
     * Worst-case asymptotic running time cost: Theta(N)
     *
     * Justification:
     *  This method has a linear asymptotic running. All lines except the for-loop are constant time operations, 
     *  which means that their costs are all Theta(1). We say that the input position is N and because the for-loop will
     *  iterate all N of the positions then our for-loop runtime cost will be: N * Theta(1) =Theta(N). Therefore the worst-case
     *  asymptotic running time cost is Theta(N).
     */
    public void insertBefore(int pos, T data) {
    DLLNode node = new DLLNode(data, null, null);
    if (head == null) { head = tail = node; return; }
    if (pos <= 0) { node.next = head; head.prev = node; head = node; return; }
    DLLNode current = head;
    for (int i = 0; i < pos && current != null; i++) current = current.next;
    if (current == null) { tail.next = node; node.prev = tail; tail = node; return; }
    node.next = current;
    node.prev = current.prev;
    current.prev.next = node;
    current.prev = node;
}
    

    /**
     * Returns the data stored at a particular position
     * @param pos : the position
     * @return the data at pos, if pos is within the bounds of the list, and null otherwise.
     *
     * Worst-case asymptotic running time cost: Theta(N)
     *
     * Justification:
     * For this method, all of the lines except the for-loop are constant time operations of Theta(1).
     * We say that the input position is N and because the for-loop will iterate all N of the positions 
     * then our for-loop runtime cost will be: N * Theta(1) =Theta(N). Therefore the worst-case asymptotic running
     *  time cost is Theta(N).
     */
    public T get(int pos) {
    if (pos < 0) return null;
    DLLNode current = head;
    for (int i = 0; i < pos && current != null; i++) current = current.next;
    return current == null ? null : current.data;
}

    /**
     * Deletes the element of the list at position pos.
     * First element in the list has position 0. If pos points outside the
     * elements of the list then no modification happens to the list.
     * @param pos : the position to delete in the list.
     * @return true : on successful deletion, false : list has not been modified. 
     *
     * Worst-case asymptotic running time cost: Theta(N)
     *
     * Justification:
     *For this method, all of the lines except the for-loop are constant time operations of Theta(1).
     * We say that the input position is N and because the for-loop will iterate all N of the positions 
     * then our for-loop runtime cost will be: N * Theta(1) = Theta(N). Therefore the worst-case asymptotic running
     * time cost is Theta(N). 
     */
    public boolean deleteAt(int pos) {
    if (pos < 0) return false;
    DLLNode current = head;
    for (int i = 0; i < pos && current != null; i++) current = current.next;
    if (current == null) return false;
    if (current.prev == null) head = current.next;
    else current.prev.next = current.next;
    if (current.next == null) tail = current.prev;
    else current.next.prev = current.prev;
    return true;
}

    /**
     * Reverses the list.
     * If the list contains "A", "B", "C", "D" before the method is called
     * Then it should contain "D", "C", "B", "A" after it returns.
     *
     * Worst-case asymptotic running time cost: Theta(N)
     *
     * Justification:
     * This operation removes the head node by adjusting a constant number of links, so the cost is Theta(1). 
     */
    public void reverse() {
    DLLNode current = head;
    while (current != null) {
        DLLNode next = current.next;
        current.next = current.prev;
        current.prev = next;
        current = next;
    }
    DLLNode formerHead = head;
    head = tail;
    tail = formerHead;
}

    /**
     * Removes all duplicate elements from the list.
     * The method should remove the _least_number_ of elements to make all elements uniqueue.
     * If the list contains "A", "B", "C", "B", "D", "A" before the method is called
     * Then it should contain "A", "B", "C", "D" after it returns.
     * The relative order of elements in the resulting list should be the same as the starting list.
     *
     * Worst-case asymptotic running time cost: Theta(N^2)
     *
     * Justification:
     *  For this method, again all of the lines in the code except for the double while-loop I have are constant time operations,
     *  meaning that their running time cost are all Theta(1). When looking at the worst-case situation, the inner while-loop will 
     *  iterate N-1 elements in our list while the outer while loop will g through N elements of the list. The running time cost for 
     *  each iteration in the inner while loop will be Theta(1). So the total cost of this inner while-loop will be (N-1) * Theta(1) = Theta(N) 
     *  and the running time cost for the outer while loop will be N * Theta(N) = Theta(N^2). hence the total running time cost for this method
     *  is Theta(N^2).
     */
     public void makeUnique() {
    for (DLLNode current = head; current != null; current = current.next) {
        DLLNode cursor = current.next;
        while (cursor != null) {
            DLLNode next = cursor.next;
            if (current.data.compareTo(cursor.data) == 0) {
                if (cursor.next == null) tail = cursor.prev;
                else cursor.next.prev = cursor.prev;
                cursor.prev.next = cursor.next;
            }
            cursor = next;
        }
    }
}


    /*----------------------- STACK API 
     * If only the push and pop methods are called the data structure should behave like a stack.
     */

    /**
     * This method adds an element to the data structure.
     * How exactly this will be represented in the Doubly Linked List is up to the programmer.
     * @param item : the item to push on the stack
     *
     * Worst-case asymptotic running time cost: Theta(1)
     *
     * Justification:
     *  This delegates to insertBefore at position zero, which adjusts only the head links, so the operation is Theta(1).
     */
    public void push(T item) { insertBefore(0, item); }

    /**
     * This method returns and removes the element that was most recently added by the push method.
     * @return the last item inserted with a push; or null when the list is empty.
     *
     * Worst-case asymptotic running time cost: Theta(N)
     *
     * Justification:
     * For this method, all of the lines except the for the while-loop are constant time operations of Theta(1).
     * We say that the size of our list is N and because the while-loop will iterate through all N-1 of the elements 
     * in the list until it reaches null at the tail then our while-loop runtime cost will be: Theta(N-1) * Theta(1) = Theta(N).
     * Therefore the worst-case asymptotic running time cost is Theta(N). 
     */
    public T pop() {
    if (head == null) return null;
    T result = head.data;
    deleteAt(0);
    return result;
}

    /*----------------------- QUEUE API
     * If only the enqueue and dequeue methods are called the data structure should behave like a FIFO queue.
     */
 
    /**
     * This method adds an element to the data structure.
     * How exactly this will be represented in the Doubly Linked List is up to the programmer.
     * @param item : the item to be enqueued to the stack
     *
     * Worst-case asymptotic running time cost: Theta(1)
     *
     * Justification:
     * For this method, all of the lines except the for the while-loop are constant time operations of Theta(1).
     * We say that the size of our list is N and because the while-loop will iterate through all N-1 of the elements 
     * in the list until it reaches null at the tail then our while-loop runtime cost will be: Theta(N-1) * Theta(1) = Theta(N).
     * Therefore the worst-case asymptotic running time cost is Theta(N).
     */
    public void enqueue(T item) { insertBefore(Integer.MAX_VALUE, item); }

     /**
     * This method returns and removes the element that was least recently added by the enqueue method.
     * @return the earliest item inserted with an equeue; or null when the list is empty.
     *
     * Worst-case asymptotic running time cost: Theta(1)
     *
     * Justification:
     * For this method it only contains one constant time operation with an if statement and the method doesn't depend on the input. 
     * Hence it has a Theta(1) runtime.
     */
    public T dequeue() {
    if (head == null) return null;
    T result = head.data;
    deleteAt(0);
    return result;
}
 

    /**
     * @return a string with the elements of the list as a comma-separated
     * list, from beginning to end
     *
     * Worst-case asymptotic running time cost:   Theta(n)
     *
     * Justification:
     *  The code consists of the lines before the for-loop, the for-loop itself and the lines after the for-loop.
     *
     *  The lines before the for loop involve 
     *  - the creation of a StringBuilder object which does not depend on the length of the list. Therefore it takes Theta(1) time.
     *  - the allocation and assignment of two variables which are constant time operations.
     *  Thus the code before the for-loop will take Theta(1) time to run.
     *
     *  The lines after the for-loop involve a single return instruction and thus take Theta(1) time.
     *
     *  The for-loop itself will iterate over all elements of the DLL. Thus it will perform Theta(N) iterations.
     *  Each iteration will involve:
     *   * The if-conditional will run:
     *       - the if-then-else conditions and branching, which are constant time operations. Thus these cost Theta(1) time.
     *       - The then-branch of the conditional calls StringBuilder's append() method, which (from the Java documentation) we know it runs in Theta(1) time.
     *       - the else-branch of the conditional involves a single assignment, thus runs in Theta(1) time.
     *     Therefore the if-then-else conditions will cost Theta(1) in the worst case.
     *   * The final call to StringBuilder's append will cost again Theta(1)
     *   * the nested call to toString() will cost time proportional to the length of the strings (but not the length of the list). 
     *     Assuming strings are relatively small compared to the size of the list, this cost will be Theta(1).
     *  Therefore each iteration of the loop will cost Theta(1).
     *  Thus the lines involving the for-loop will run in Theta(N)*Theta(1) = Theta(N).
     *
     * Therefore this method will run in Theta(1) + Theta(1) + Theta(N) = Theta(N) time in the worst case.
     *
     */
    public String toString() 
    {
      StringBuilder s = new StringBuilder();
      boolean isFirst = true; 

      // iterate over the list, starting from the head
      for (DLLNode iter = head; iter != null; iter = iter.next)
      {
        if (!isFirst)
        {
          s.append(",");
        } else {
          isFirst = false;
        }
        s.append(iter.data.toString());
      }

      return s.toString();
    }


}

