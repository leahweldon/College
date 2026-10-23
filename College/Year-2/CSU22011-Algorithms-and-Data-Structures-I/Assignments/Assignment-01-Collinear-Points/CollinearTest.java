package csu22011_a1;

import static org.junit.Assert.*;

import org.junit.Test;
import org.junit.Ignore;
import org.junit.runner.RunWith;
import org.junit.runners.JUnit4;


import java.util.Arrays;

//-------------------------------------------------------------------------
/**
 *  Test class for Collinear.java
 *
 *  @author  
 *  @version 03/10/22 22:33:19
 */
@RunWith(JUnit4.class)
public class CollinearTest
{
    //~ Constructor ........................................................
    @Test
    public void testConstructor()
    {
      new Collinear();
    }

    //~ Public Methods ........................................................

    // ----------------------------------------------------------
    /**
     * Check that the two methods work for empty arrays
     */

    @Test
    public void testEmpty()
    {
        int expectedResult = 0;

        assertEquals("countCollinear with 3 empty arrays should return zero",     expectedResult, Collinear.countCollinear(new int[0], new int[0], new int[0]));
        assertEquals("countCollinearFast with 3 empty arrays should return zero", expectedResult, Collinear.countCollinearFast(new int[0], new int[0], new int[0]));
    }

    // TODO: write more tests here to cover 100% of the instructions and the branches of Collinear.java

    @Test
    public void testOneElementArrays()
    {
        int expectedResult = 1;
        int[] a1 = {1};
        int[] a2 = {2};
        int[] a3 = {3};

        assertEquals("countCollinear with one element arrays should return one",     expectedResult, Collinear.countCollinear(a1, a2, a3));
        assertEquals("countCollinearFast with one element arrays should return one", expectedResult, Collinear.countCollinearFast(a1, a2, a3));
    }
    
    
    @Test
    public void testThreeElementArray()
    {
        int expectedResult = 2;
        int[] a1 = {10, 5, 9};
        int[] a2 = {20, 1, 4};
        int[] a3 = {30, 3, 9};      
    

        assertEquals("countCollinear with three element arrays should return two",     expectedResult, Collinear.countCollinear(a1, a2, a3));
        assertEquals("countCollinearFast with three element arrays should return two", expectedResult, Collinear.countCollinearFast(a1, a2, a3));
        
    }
    
    
    @Test
    public void testFiveElementArray()
    {
        int expectedResult = 1;
        int[] a1 = {1, 2, 3, 4, 5};
        int[] a2 = {6, 7, 8, 9, 10};
        int[] a3 = {2, 1, 3, 4, 7}; 

        assertEquals("countCollinear with five element arrays should return one",     expectedResult, Collinear.countCollinear(a1, a2, a3));
        assertEquals("countCollinearFast with five element arrays should return one", expectedResult, Collinear.countCollinearFast(a1, a2, a3));
    }
    
}

