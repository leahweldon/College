/*  SELF ASSESSMENT of whether my code is easy to understand.
   1. Did I use easy-to-understand meaningful variable and constant names?
       Mark out of 15:15  
       Comment: Yes, I did use easy-to-understand meaningful variable and constant names such as the
       constant name "SECONDS_IN_HOUR" for the number of seconds in an hour and the variable name
       " brakingDistance" for the breaking distance of the car. 
   2. Did I format the variable and constant names properly?
       Mark out of 5:5  
       Comment: Yes, I did format them correctly. For the variables I used the the lowerCamelCase
       such as "stoppingDistance" and I used all upper case for my constants such as "METRES_IN_KM"
   3. Did I indent the code appropriately?
       Mark out of 10:10   
       Comment: Yes, my code is indented correctly.
      Total Mark out of  30 (Add all the previous marks):30 
*/
import java.util.Scanner;
public class StoppingDistance2 {

	public static final double FAST_REACTION_AGE = 50;
	public static final double NORMAL_REACTION_AGE = 59;
	public static final double SLOW_REACTION_AGE = 60;
	public static final int SECONDS_IN_HOUR = 3600;
	public static final int METRES_IN_KM = 1000;
	public static final int MULTIPLICATION_VALUE = 250;
	
	public static void main(String[] args) {
		
		System.out.print("Enter vehicle speed in km/hr> ");
		Scanner inputScanner = new Scanner( System.in );
		double speedKmPerHour = inputScanner.nextDouble();
		
		System.out.print("Enter age in years> ");
		int	age	= inputScanner.nextInt();
		
		System.out.print("Is the road wet (Yes/No)? ");
		String roadWetAnswer = inputScanner.next();
		inputScanner.close();
		
		boolean roadWet = roadWetAnswer.equalsIgnoreCase("Yes");
		double coefficentOfFriction;
		if (!roadWet)
		{
			System.out.println("As the road is dry, the coefficient of friction is 0.8 ");
			coefficentOfFriction = 0.8;
		}
	    else 
	    {
			System.out.println("As the road is wet, the coefficient of friction is 0.4 ");
			coefficentOfFriction = 0.4;
	    }   
		
		double reactionTime = 0;
	    if (age < FAST_REACTION_AGE )
	    {
	    	 System.out.println("As the driver is " + age +" years old, his/her reaction time is 2.0s ");
	    	 reactionTime = 2.0;
	    }
	    else if (( age > FAST_REACTION_AGE)	&& ( age <= NORMAL_REACTION_AGE ))
	    {
	    	System.out.println("As the driver is " + age +" years old, his/her reaction time is 2.5s ");
	    	reactionTime = 2.5;
	    }
	    else if ( age > SLOW_REACTION_AGE ) 
	    {
	    	System.out.println("As the driver is " + age +" years old, his/her reaction time is 3.0s ");
	    	reactionTime = 3.0;
	    }
		
	    double speedKmPerSecond = ( speedKmPerHour / SECONDS_IN_HOUR );
	    double speedMetresPerSecond = ( speedKmPerSecond * METRES_IN_KM);
		double brakingDistance = ((speedKmPerHour * speedKmPerHour) / ( coefficentOfFriction * MULTIPLICATION_VALUE ));
		double reactionDistance = (speedMetresPerSecond * reactionTime);
	    double stoppingDistance = (reactionDistance + brakingDistance);
	    
	    System.out.printf("At a speed of %.1fkm/hr, the reaction distance is %.0fm,"
	    		+ " the braking distance is %.0fm, and so the stopping distance is %.0fm"
	    		, speedKmPerHour, reactionDistance, brakingDistance, stoppingDistance);	
	}

}
