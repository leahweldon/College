/*  SELF ASSESSMENT of whether my code is easy to understand.
   1. Did I use easy-to-understand meaningful variable names?
       Mark out of 5:5   
       Comment: Yes, I did you meaningful variable names such as " enteredPercentage" for the percentage 
       given by the user.
   2. Did I format the variable names properly (in lowerCamelCase)?
       Mark out of 5:5  
       Comment: Yes, I used "lowerCamelCase" when labeling my variables.
   3. Did I indent the code appropriately?
       Mark out of 5:5  
       Comment: Yes, my code is indented correctly.
   4. Did I implement a switch statement as required?
       Mark out of 10:10  
       Comment: Yes, I have a switch statement in my code.
     Total Mark out of 25 (Add all the previous marks):25  
*/

import java.util.Scanner;

public class PercentageToGradeConverter {
	
	public static final double MAXIMUM_PERCENTAGE = 100.0;
	public static final double MINIMUM_PERCENTAGE = 0.0;

	public static void main(String[] args) {
		Scanner input = new Scanner( System.in );
		double enteredPercentage = 0;
		boolean endLoop = false;
		
		do
		{
			System.out.print ("Enter a percentage (or 'quit' to finish)> ");
			boolean errorString = false;
			boolean errorPercentage = false;
			
			if (input.hasNextDouble())
			{
				double percentageToTest = input.nextDouble();
				if (( percentageToTest >= MINIMUM_PERCENTAGE) && (percentageToTest <= MAXIMUM_PERCENTAGE ))
				{
					enteredPercentage = percentageToTest;
					int roundedPercentage = (int)Math.round(enteredPercentage);
					int dividedPercentage = roundedPercentage/10;
				    switch (dividedPercentage)
					{
					case 10:
						System.out.print("The grade for " + enteredPercentage +"% is a I\n");
						break;
					case 9:
						System.out.print("The grade for " + enteredPercentage +"% is a I\n");
						break;
					case 8:
						System.out.print("The grade for " + enteredPercentage +"% is a I\n");
						break;
					case 7:
						if (roundedPercentage >= 70)
							System.out.print("The grade for " + enteredPercentage +"% is a I\n");
						else
							System.out.print("The grade for " + enteredPercentage +"% is a II.1\n");	
						break;
					case 6:
						if (roundedPercentage >= 60)
							System.out.print("The grade for " + enteredPercentage +"% is a II.1\n");
						else
							System.out.print("The grade for " + enteredPercentage +"% is a II.2\n");
						break;
					case 5:
						if (roundedPercentage >= 50)
							System.out.print("The grade for " + enteredPercentage +"% is a II.2\n");
						else
	              			System.out.print("The grade for " + enteredPercentage +"% is a III\n");
						break;
					case 4:
						if (roundedPercentage >= 40)
							System.out.print("The grade for " + enteredPercentage +"% is a III\n");
						else
							System.out.print("The grade for " + enteredPercentage +"% is an F1\n");
						break;
					case 3:
						if (roundedPercentage >= 35)
							System.out.print("The grade for " + enteredPercentage +"% is an F1\n");
						else
							System.out.print("The grade for " + enteredPercentage +"% is an F2\n");
						break;
					case 2:
						System.out.print("The grade for " + enteredPercentage +"% is an F2\n");
						break;
					case 1:
						System.out.print("The grade for " + enteredPercentage +"% is an F2\n");
						break;
					case 0:
						System.out.print("The grade for " + enteredPercentage +"% is an F2\n");
						break;
					default:
					}
				}
				else
					errorPercentage = true;
			}
			else if (input.hasNext())
			{ 
				String word = input.next();
				if (word.equals("quit"))
					endLoop = true;
				else 
					errorString = true;
			}
			if (errorString)
				System.out.print("Error: Enter a number between 0.0 and 100.0"
						+ ", or the word quit to exit the program.");
			if (errorPercentage)
				System.out.print("Error: Percentages must be between 0.0% and 100.0%");
		}
		while(!endLoop);
		input.close();


	}

}
