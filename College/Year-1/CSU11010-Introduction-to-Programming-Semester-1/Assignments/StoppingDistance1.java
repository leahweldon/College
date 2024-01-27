/*  SELF ASSESSMENT of whether my code is easy to understand.
   1. Did I use appropriate CONSTANTS instead of numbers within the code?
       Mark out of 5:5    
       Comment: Yes, I used appropriate CONSTANTS instead of numbers within my code. For example I
       "KM_PER_HR_TO_M_PER_S"  for the number used to convert kilometers per hour to metres per second.
   2. Did I use easy-to-understand, meaningful CONSTANT names?
       Mark out of 5:5  
       Comment: Yes, I used meaningful CONSTANT names.
   3. Did I format the CONSTANT names properly (in UPPERCASE)?
       Mark out of 5:5  
       Comment: Yes I formated the constant names correctly using upper case as required in my code. 
   4. Did I use easy-to-understand meaningful variable names?
       Mark out of 10:10   
       Comment: Yes, I used easy-to-understand variable names such as "reactionDistance" when referring
       to the reaction distance.
   5. Did I format the variable names properly (in lowerCamelCase)?
       Mark out of 5:5  
       Comment: Yes, I formated the variable names appropriately. For example I used "reactionDistance"
       when referring to the reaction distance and I kept the "r" lower case and the "D" upper case as
       required.
   6. Did I indent the code appropriately?
       Mark out of 10:10  
       Comment: Yes, I indented the code correctly and I also spaced out the code appropriately 
       to make it easier to read.
     Total Mark out of  40 (Add all the previous marks): 40 
*/
import java.util.Scanner;

public class StoppingDistance1 {

	public static final int DIVISION_VALUE = 20;
	public static final double KM_PER_HR_TO_M_PER_S = 3.6; 
	
	public static void main(String[] args) {
		System.out.print("Enter vehicle speed in km/hr> ");
		Scanner inputScanner = new Scanner( System.in );
		double speed = inputScanner.nextDouble();
		
		System.out.print("Enter reaction time in seconds> ");
		double time = inputScanner.nextDouble();
		
		inputScanner.close();
		
		double SpeedMetresPerSecond = (speed / KM_PER_HR_TO_M_PER_S);
		double reactionDistance = (SpeedMetresPerSecond * time);
		double brakingDistance = ((SpeedMetresPerSecond * SpeedMetresPerSecond) / DIVISION_VALUE);
		double stoppingDistance = (reactionDistance + brakingDistance);
		
		System.out.printf("At a speed of %.1fkm/hr and with a reaction time of %.1fs,"
				+ " the stopping distance would be %.1fm" , speed, time, stoppingDistance);
		
		

	}

}
