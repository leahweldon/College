/*
 * Write a program which computes the Body Mass Index (BMI) of a person.  The BMI is
 * computed by dividing the weight of a person (in kgs) by the square of the height of
 * the person in metres.
 * 
 * Notes:
 *  - Your program will have input, computation and output.
 *  - You can use either the command line or dialog boxes for input and output.

 */
import java.util.Scanner;

public class BMI {

	public static void main(String[] args) {
	
		System.out.print("What is your weight in kg? ");
		Scanner type = new Scanner ( System.in );
		double weight = type.nextDouble();
		
		System.out.print("What is your height in metres? ");
		double height = type.nextDouble();
		
		type.close();
		
		double yourBMI = ( weight / (height * height ));
		System.out.println("Your BMI is " + yourBMI);
		
		
	}
	
}


