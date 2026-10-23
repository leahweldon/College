package csu22011_a3;

import static org.junit.Assert.*;

import org.junit.Test;
import org.junit.runner.RunWith;
import org.junit.runners.JUnit4;

//-------------------------------------------------------------------------
/**
 *  Test class for Doubly Linked List
 *
 *  @version 3.1 09/11/15 11:32:15
 *
 *  @author Leah Weldon 
 */

@RunWith(JUnit4.class)
public class BSTTest
{
	
  @Test
  public void testContains()
  {
	  BST<Integer, Integer> bst = new BST<Integer, Integer>();
	  assertEquals("Checking empty tree", false, bst.contains(null));
	  bst.put(7, 7);  
	  assertEquals("Checking constructed tree", true, bst.contains(7));
	  bst.put(8, 8);    
	  bst.put(3, 3);     
	  bst.put(1, 1);      
	  bst.put(2, 2); 
	  assertEquals("Checking constructed tree", true, bst.contains(1));
	  bst.put(6, 6);     
	  bst.put(4, 4);  
	  bst.put(5, 5);

	  assertEquals("Checking constructed tree", true, bst.contains(8));
	  assertEquals("Checking constructed tree", true, bst.contains(3));
	  
  }
  
	
  @Test
  public void testGet()
  {
	  BST<Integer, Integer> bst = new BST<Integer, Integer>();
	  assertEquals("Test if it is empty", true, bst.isEmpty());
	  bst.put(1, 1);
	  bst.get(1);
	  bst.get(0);
  }
  
  @Test 
  public void testPut() {
	  BST<Integer, Integer> bst = new BST<Integer, Integer>();
      bst.put(10, null); 
      assertEquals("Testing if our value is null", false, bst.contains(10));
      bst.put(7, 7);       
      bst.put(8, 8);    
      bst.put(3, 3);     
      bst.put(1, 1);      
      bst.put(2, 2);   
      bst.put(6, 6);     
      bst.put(4, 4);  
      bst.put(5, 5); 
      assertEquals("Checking if key 6 is inserted into the tree", true, bst.contains(6));
      assertEquals("Checking existent key 4", "4", bst.get(4).toString());
      assertEquals("Checking if key 1 is inserted into the tree", true, bst.contains(1));
      assertEquals("Checking existent key 7", "7", bst.get(7).toString());
      assertEquals("Checking if key 12 is inserted into the tree", false, bst.contains(12));
      assertEquals("Checking for a non-existent key in the tree", null, bst.get(12));
      assertEquals("Checking if key 8 is inserted into the tree", true, bst.contains(2));
      bst.put(2, 20);
      assertEquals("Replacing the existing key 2 with a new value", "20", bst.get(2).toString());
  }
  
  @Test
  public void testDeleteMax() {
	  BST<Integer, Integer> bst = new BST<Integer, Integer>();
	  bst.delete(1);
      assertEquals("Deleting from empty tree", "()", bst.printKeysInOrder());
	  bst.put(7, 7);       
      bst.put(8, 8);    
      bst.put(3, 3);     
      bst.put(1, 1);      
      bst.put(2, 2);   
      bst.put(6, 6);     
      bst.put(4, 4);  
      bst.put(5, 5);
      bst.delete(9);
      assertEquals("Deleting non-existent key",
              "(((()1(()2()))3((()4(()5()))6()))7(()8()))", bst.printKeysInOrder());
      bst.delete(8);
      assertEquals("Deleting leaf", "(((()1(()2()))3((()4(()5()))6()))7())", bst.printKeysInOrder());
      bst.delete(5);
      bst.deleteMax();
      
  }
  
   @Test 
  public void testMax1() {
	  BST<Integer, Integer> bst = new BST<Integer, Integer>();
	  bst.delete(1);
      assertEquals("Deleting from empty tree", "()", bst.printKeysInOrder());
	  bst.put(7, 7);       
      bst.put(8, 8);    
      bst.put(3, 3);     
      bst.put(1, 1);      
      bst.put(2, 2);   
      bst.put(6, 6);     
      bst.put(4, 4);  
      bst.put(5, 5);
      bst.delete(9);
      assertEquals("Deleting non-existent key",
              "(((()1(()2()))3((()4(()5()))6()))7(()8()))", bst.printKeysInOrder());
      bst.delete(8);
      assertEquals("Deleting leaf", "(((()1(()2()))3((()4(()5()))6()))7())", bst.printKeysInOrder());
      bst.delete(5);
      bst.deleteMax();
  }
  
  
  @Test 
  public void testHeight() {
  
  BST<Integer, Integer> bst = new BST<Integer, Integer>();
  assertEquals("Checking height of no tree existed", -1, bst.height());

  bst.put(7, 7);
  bst.height();
  bst.put(8, 8);
  bst.put(3, 3);
  bst.put(1, 1);
  bst.height();
  bst.put(2, 2);
  bst.height();
  bst.put(6, 6);
  bst.put(4, 4);
  bst.put(5, 5);
  
  assertEquals("Checking height of constructed tree", 4, bst.height());
  bst.delete(3);
  
  assertEquals("Checking height of the tree after deleting a node with two children", 4, bst.height());
  }
  
  @Test 
  public void testMedian() {
  BST<Integer, Integer> bst = new BST<Integer, Integer>();
  assertEquals("Testing median of an empty tree", null, bst.median());
  bst.put(7, 7);       
  bst.put(8, 8);    
  bst.put(3, 3);     
  bst.put(1, 1);      
  bst.put(2, 2);   
  bst.put(6, 6);     
  bst.put(4, 4);  
  bst.put(5, 5); 
  
  assertEquals("Testing a multiple-node tree", "4", bst.median().toString());
  }
 
  
  /** <p>Test {@link BST#prettyPrintKeys()}.</p> */
      
 @Test
 public void testPrettyPrint() {
     BST<Integer, Integer> bst = new BST<Integer, Integer>();
     assertEquals("Checking pretty printing of empty tree",
             "-null\n", bst.prettyPrintKeys());
      
                          //  -7
                          //   |-3
                          //   | |-1
                          //   | | |-null
     bst.put(7, 7);       //   | |  -2
     bst.put(8, 8);       //   | |   |-null
     bst.put(3, 3);       //   | |    -null
     bst.put(1, 1);       //   |  -6
     bst.put(2, 2);       //   |   |-4
     bst.put(6, 6);       //   |   | |-null
     bst.put(4, 4);       //   |   |  -5
     bst.put(5, 5);       //   |   |   |-null
                          //   |   |    -null
                          //   |    -null
                          //    -8
                          //     |-null
                          //      -null
     
     String result = 
      "-7\n" +
      " |-3\n" + 
      " | |-1\n" +
      " | | |-null\n" + 
      " | |  -2\n" +
      " | |   |-null\n" +
      " | |    -null\n" +
      " |  -6\n" +
      " |   |-4\n" +
      " |   | |-null\n" +
      " |   |  -5\n" +
      " |   |   |-null\n" +
      " |   |    -null\n" +
      " |    -null\n" +
      "  -8\n" +
      "   |-null\n" +
      "    -null\n";
     assertEquals("Checking pretty printing of non-empty tree", result, bst.prettyPrintKeys());
     }

  
     /** <p>Test {@link BST#delete(Comparable)}.</p> */
     @Test
     public void testDelete() {
         BST<Integer, Integer> bst = new BST<Integer, Integer>();
         bst.delete(1);
         assertEquals("Deleting from empty tree", "()", bst.printKeysInOrder());
         
         bst.put(7, 7);   //        _7_
         bst.put(8, 8);   //      /     \
         bst.put(3, 3);   //    _3_      8
         bst.put(1, 1);   //  /     \
         bst.put(2, 2);   // 1       6
         bst.put(6, 6);   //  \     /
         bst.put(4, 4);   //   2   4
         bst.put(5, 5);   //        \
                          //         5
         
         assertEquals("Checking order of constructed tree",
                 "(((()1(()2()))3((()4(()5()))6()))7(()8()))", bst.printKeysInOrder());
         
         bst.delete(9);
         assertEquals("Deleting non-existent key",
                 "(((()1(()2()))3((()4(()5()))6()))7(()8()))", bst.printKeysInOrder());
 
         bst.delete(8);
         assertEquals("Deleting leaf", "(((()1(()2()))3((()4(()5()))6()))7())", bst.printKeysInOrder());
 
         bst.delete(6);
         assertEquals("Deleting node with single child",
                 "(((()1(()2()))3(()4(()5())))7())", bst.printKeysInOrder());
 
         bst.delete(3);
         assertEquals("Deleting node with two children",
                 "(((()1())2(()4(()5())))7())", bst.printKeysInOrder());
         
         bst.delete(4);
         assertEquals("Deleting node with two children",
                 "(((()1())2(()5()))7())", bst.printKeysInOrder());
         
         bst.put(9, 9);
         bst.put(10, 10);
         bst.delete(9);
         bst.delete(10);
         bst.delete(9);
         bst.delete(1);
     }
     
}

