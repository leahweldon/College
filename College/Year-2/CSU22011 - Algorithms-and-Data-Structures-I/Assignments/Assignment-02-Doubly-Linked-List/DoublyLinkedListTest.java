package csu22011_a2;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertFalse;
import static org.junit.Assert.assertTrue;
import static org.junit.Assert.assertNull;

import org.junit.Test;
import org.junit.Ignore;
import org.junit.runner.RunWith;
import org.junit.runners.JUnit4;

//-------------------------------------------------------------------------
/**
 *  Test class for Doubly Linked List
 *
 *  @author  Leah Weldon
 *  @version 11/10/2022 v2
 */
@RunWith(JUnit4.class)
public class DoublyLinkedListTest
{
    //~ Constructor ........................................................
    @Test
    public void testConstructor()
    {
      new DoublyLinkedList<Integer>();
    }

    //~ Public Methods ........................................................

    // ----------------------------------------------------------
    /**
     * Check if the insertBefore works
     */
    @Test
    public void testInsertBefore()
    {
        // test non-empty list
        DoublyLinkedList<Integer> testDLL = new DoublyLinkedList<Integer>();
        testDLL.insertBefore(0,1);
        testDLL.insertBefore(1,2);
        testDLL.insertBefore(2,3);

        testDLL.insertBefore(0,4);
        assertEquals( "Checking insertBefore to a list containing 3 elements at position 0", "4,1,2,3", testDLL.toString() );
        testDLL.insertBefore(1,5);
        assertEquals( "Checking insertBefore to a list containing 4 elements at position 1", "4,5,1,2,3", testDLL.toString() );
        testDLL.insertBefore(2,6);       
        assertEquals( "Checking insertBefore to a list containing 5 elements at position 2", "4,5,6,1,2,3", testDLL.toString() );
        testDLL.insertBefore(-1,7);        
        assertEquals( "Checking insertBefore to a list containing 6 elements at position -1 - expected the element at the head of the list", "7,4,5,6,1,2,3", testDLL.toString() );
        testDLL.insertBefore(7,8);        
        assertEquals( "Checking insertBefore to a list containing 7 elemenets at position 8 - expected the element at the tail of the list", "7,4,5,6,1,2,3,8", testDLL.toString() );
        testDLL.insertBefore(700,9);        
        assertEquals( "Checking insertBefore to a list containing 8 elements at position 700 - expected the element at the tail of the list", "7,4,5,6,1,2,3,8,9", testDLL.toString() );

        // test empty list
        testDLL = new DoublyLinkedList<Integer>();
        testDLL.insertBefore(0,1);        
        assertEquals( "Checking insertBefore to an empty list at position 0 - expected the element at the head of the list", "1", testDLL.toString() );
        testDLL = new DoublyLinkedList<Integer>();
        testDLL.insertBefore(10,1);        
        assertEquals( "Checking insertBefore to an empty list at position 10 - expected the element at the head of the list", "1", testDLL.toString() );
        testDLL = new DoublyLinkedList<Integer>();
        testDLL.insertBefore(-10,1);        
        assertEquals( "Checking insertBefore to an empty list at position -10 - expected the element at the head of the list", "1", testDLL.toString() );
     }

    @Test
    public void isEmpty()
    {
    	// testing for empty list
    	DoublyLinkedList<Integer> testDLL = new DoublyLinkedList<Integer>();
    	assertEquals( "Checking isEmpty to an empty list - expected return to be true", true, testDLL.isEmpty());
    	
    	// testing for non-empty list
    	testDLL = new DoublyLinkedList<Integer>();
    	testDLL.insertBefore(0,1);
        testDLL.insertBefore(1,2);
        testDLL.insertBefore(2,3);
    	assertEquals( "Checking isEmpty to a non-empty list - expected return to be false", false, testDLL.isEmpty());
    }
    
    @Test
    public void testGet()
    {
    	// testing for empty list
    	DoublyLinkedList<Integer> testDLL = new DoublyLinkedList<Integer>();
    	assertEquals( "Checking get from an empty list at position 1 - expected null", null, testDLL.get(1));
    	
    	 testDLL = new DoublyLinkedList<Integer>();
    	 testDLL.get(-1);
    	 assertEquals( "Checking get from a list containing 3 elements at position -1 - expected return to be null", null, testDLL.get(-1));
         testDLL.insertBefore(0,1);
         assertEquals( "Checking get from a list containing 3 elements at position 0", "1", testDLL.get(0).toString());
         testDLL.insertBefore(1,2);
         assertEquals( "Checking get from a list containing 3 elements at position 1", "2", testDLL.get(1).toString());
         testDLL.insertBefore(2,3);
         assertEquals( "Checking get from a list containing 3 elements at position 2", "3", testDLL.get(2).toString());
    }
    
    @Test
    public void deleteAt()
    {
    	// testing for empty list
    	DoublyLinkedList<Integer> testDLL = new DoublyLinkedList<Integer>();
    	assertEquals( "Checking deleteAt from an empty list at position 0 - expected false", false, testDLL.deleteAt(0));
    	assertEquals( "Checking deleteAt from an empty list at position -1 - expected false", false, testDLL.deleteAt(-1));
    	testDLL = new DoublyLinkedList<Integer>();
        testDLL.insertBefore(0,1);
        testDLL.insertBefore(1,2);
        testDLL.insertBefore(2,3);
        testDLL.insertBefore(3,4);
        testDLL.insertBefore(4,5);
        testDLL.insertBefore(5,6);
        testDLL.deleteAt(-1);
        testDLL.deleteAt(0);
        assertEquals( "Checking deleteAt from a list containing 6 elements at position 0 - expected the deleted element at the head of the list", "2,3,4,5,6", testDLL.toString());
        testDLL.deleteAt(1);
        testDLL.deleteAt(3);
        assertEquals( "Checking deleteAt from a list containing 5 elements at position 3 - expected the deleted element at the tail of the list", "2,4,5", testDLL.toString());
       testDLL.deleteAt(1);
        assertEquals( "Checking deleteAt from a list containing 4 elements at position 1", "2,5", testDLL.toString());
        
        testDLL = new DoublyLinkedList<Integer>();
        testDLL.insertBefore(0,1);
        testDLL.insertBefore(1,2);
        testDLL.insertBefore(2,3);
        
        assertEquals( "Checking deleteAt from a list containing 3 elements at position -20 - expected false", false, testDLL.deleteAt(10));
        assertEquals( "Checking deleteAt from a list containing 3 elements at position -20", "1,2,3", testDLL.toString());
    }
    
    
    @Test
    public void testReverse()
    {
    	// testing for empty list
    	DoublyLinkedList<Integer> testDLL = new DoublyLinkedList<Integer>();
    	testDLL.reverse();
    	assertEquals( "Checking reverse with an empty list", "", testDLL.toString());
    	
    	testDLL = new DoublyLinkedList<Integer>();
    	testDLL.insertBefore(0, 1);
		testDLL.insertBefore(1, 2);
		testDLL.insertBefore(2, 3);
		testDLL.insertBefore(3, 4);
		testDLL.insertBefore(4, 5);
		testDLL.insertBefore(5, 6);
		testDLL.insertBefore(6, 7);
		testDLL.reverse();
		assertEquals( "Checking reverse with a list containing 7 elements", "7,6,5,4,3,2,1", testDLL.toString());
		
		testDLL = new DoublyLinkedList<Integer>();
    	testDLL.insertBefore(0, 1);
    	testDLL.reverse();
    	assertEquals( "Checking reverse with a list containing 1 element", "1", testDLL.toString());
    }
    @Test
    public void testMakeUnique()
    {
    	// testing for empty list
    	DoublyLinkedList<Integer> testDLL = new DoublyLinkedList<Integer>();
    	testDLL.makeUnique();
    	assertEquals( "Checking makeUnique with an empty list", "", testDLL.toString());
    	
    	testDLL = new DoublyLinkedList<Integer>();
        testDLL.insertBefore(0,1);
        testDLL.insertBefore(1,1);
        testDLL.insertBefore(2,2);
        testDLL.insertBefore(3,4);
        testDLL.insertBefore(4,4);
        testDLL.insertBefore(5,7);
        testDLL.makeUnique();
        assertEquals( "Checking reverse with a 6-element list containing 2 duplicate elements", "1,2,4,7", testDLL.toString());
        testDLL = new DoublyLinkedList<Integer>();
        testDLL.insertBefore(0,2);
        testDLL.insertBefore(1,2);
        testDLL.insertBefore(2,2);
        testDLL.insertBefore(3,1);
        testDLL.insertBefore(4,1);
        testDLL.insertBefore(5,1);
        testDLL.makeUnique();
        assertEquals( "Checking reverse with a 6-element list containing 4 duplicate elements", "2,1", testDLL.toString());
        testDLL.insertBefore(1,3);
        testDLL.makeUnique();
        assertEquals( "Checking reverse with a 3-element list containing no duplicates", "2,3,1", testDLL.toString());
    }
    
    @Test
    public void testPush()
    {
    	// testing for empty list
    	DoublyLinkedList<Integer> testDLL = new DoublyLinkedList<Integer>();
    	 testDLL.push(1);
         testDLL.push(2);
         testDLL.push(3);
         testDLL.push(4);
         testDLL.push(5);
         testDLL.push(6);
         assertEquals( "Checking push onto a stack", "6,5,4,3,2,1", testDLL.toString());
         testDLL.push(7);
         assertEquals( "Checking push onto a stack", "7,6,5,4,3,2,1", testDLL.toString());
         testDLL.push(8);
         assertEquals( "Checking push onto a stack", "8,7,6,5,4,3,2,1", testDLL.toString());
         testDLL.push(9);
         assertEquals( "Checking push onto a stack", "9,8,7,6,5,4,3,2,1", testDLL.toString());
    }
    
    @Test
    public void testPop()
    {
    	// testing for empty list
    	DoublyLinkedList<Integer> testDLL = new DoublyLinkedList<Integer>();
    	 testDLL.push(1);
         testDLL.push(2);
         testDLL.push(3);
         testDLL.push(4);
         testDLL.push(5);
         assertEquals( "Checking pop from the stack", "5", testDLL.pop().toString());
         assertEquals( "Checking elements on the stack", "4,3,2,1", testDLL.toString());
         assertEquals( "Checking pop from the stack", "4", testDLL.pop().toString());
         assertEquals( "Checking pop from the stack", "3", testDLL.pop().toString());
         assertEquals( "Checking pop from the stack", "2", testDLL.pop().toString());
         assertEquals( "Checking pop from the stack", "1", testDLL.pop().toString());
         assertEquals( "Checking elements on the stack", "", testDLL.toString() );
         assertEquals( "Checking pop from an empty stack", null, testDLL.pop());
    }
    
    @Test
    public void testEnqueue()
    {
    	// testing for empty list
    	DoublyLinkedList<Integer> testDLL = new DoublyLinkedList<Integer>();
    	testDLL.enqueue(1);
		testDLL.enqueue(2);
		testDLL.enqueue(3);
        testDLL.enqueue(1);
        assertEquals( "Checking testEnqueue  ", "1,2,3,1", testDLL.toString());
        testDLL.enqueue(7);
        assertEquals( "Checking testEnqueue  ", "1,2,3,1,7", testDLL.toString());
    }
    
    @Test
    public void testDequeue()
    {
    	// testing for empty list
    	DoublyLinkedList<Integer> testDLL = new DoublyLinkedList<Integer>();
    	testDLL.dequeue();
    	testDLL.enqueue(1);
        testDLL.enqueue(2);
        testDLL.enqueue(3);
        testDLL.enqueue(4);
        testDLL.enqueue(5);
        assertEquals( "Checking dequeue from the queue", "1", testDLL.dequeue().toString() );
        assertEquals( "Checking elements in the queue", "2,3,4,5", testDLL.toString() );
        assertEquals( "Checking dequeue from the queue", "2", testDLL.dequeue().toString() );
        assertEquals( "Checking dequeue from the queue", "3", testDLL.dequeue().toString() );
        assertEquals( "Checking elements in the queue", "4,5", testDLL.toString() );
        assertEquals( "Checking dequeue from the queue", "4", testDLL.dequeue().toString() );
        assertEquals( "Checking dequeue from the queue", "5", testDLL.dequeue().toString() );
        assertEquals( "Checking elements in the queue", "", testDLL.toString() );
        assertEquals( "Checking dequeue from an empty queue", null, testDLL.dequeue());
    }
  

}
