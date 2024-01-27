/*  SELF ASSESSMENT of whether my code is easy to understand.
   1. Did I use easy-to-understand meaningful and properly formatted variable names and constants?
       Mark out of 5:5   
       Comment: Yes, I have used meaningful and correctly formated variable names and constants.
    2. Did I indent the code appropriately?
       Mark out of 5:5   
       Comment: Yes, my code is correctly indented.
   3. Did I make use of the functions appropriately within main and the other functions?
       Mark out of 5:5   
       Comment: Yes, I used the functions I created appropriately.
   4. Have I avoided inappropriate duplication of code?
       Mark out of 5:5   
       Comment: Yes, I avoided inappropriate duplication of my code.
     Total Mark out of  20 (Add all the previous marks):20  
*/
import java.util.Scanner;

public class StoppingDistance3 {
	
	public static final int MULTIPLICATION_VALUE = 250;
	public static final double ONE_SECOND = 1.0;
	public static final int AGE_SUBTRACTION_VALUE = 24;
	public static final double REACTION_TIME_MULTIPLICATION_VALUE = 0.05;
	public static final int SECONDS_IN_HOUR = 3600;
	public static final int METRES_IN_KM = 1000;
	
	 public static double computeCoefficientOfFriction(boolean roadIsIcy, boolean roadIsWet)
	 {
	 double coefficentOfFriction = 0;
	 if (!roadIsIcy && !roadIsWet)
	 {
		 coefficentOfFriction = 0.8;
	 }
	 else if (roadIsWet && !roadIsIcy)
	 {
		 coefficentOfFriction = 0.4;
	 }
	 else
	 {
		 coefficentOfFriction = 0.1;
	 }
	 return coefficentOfFriction;
	 }
	  
	 public static double computeBrakingDistance(double vehicleSpeed, boolean roadIsIcy, boolean roadIsWet)
	 {
		 double brakingDistance = ((vehicleSpeed * vehicleSpeed) / (computeCoefficientOfFriction(roadIsIcy,roadIsWet)  * MULTIPLICATION_VALUE )); 
		 return brakingDistance;
	 }
	 
	 public static double computeReactionDistance(double vehicleSpeed, int age)
	 {
		 double speedKmPerSecond = ( vehicleSpeed / SECONDS_IN_HOUR );
		 double speedMetresPerSecond = ( speedKmPerSecond * METRES_IN_KM);
		 double reactionTime = ONE_SECOND + (Math.abs( age - AGE_SUBTRACTION_VALUE )* REACTION_TIME_MULTIPLICATION_VALUE);
		 double reactionDistance = ( speedMetresPerSecond * reactionTime);
		 return reactionDistance;
	 }
	 
	 public static int computeStoppingDistance(double vehicleSpeed, int age, boolean roadIsIcy, boolean roadIsWet)
	 {
		 int stoppingDistance = ((int)(Math.round(computeReactionDistance(vehicleSpeed, age))) + (int)(Math.round(computeBrakingDistance(vehicleSpeed, roadIsIcy, roadIsWet))));
	     return stoppingDistance;
	 }
	 
	public static void main(String[] args) {
	    Scanner inputScanner = new Scanner( System.in );
	    double vehicleSpeed = 0;
	    int age = 0;
	    boolean errorVehicleSpeed = true;
		do
		{
			System.out.print("Enter vehicle speed in km/hr> ");
			
			if ((inputScanner.hasNextDouble()))
			{
				vehicleSpeed = inputScanner.nextDouble();
				errorVehicleSpeed = false;
			}
			else
			{
				System.out.println("Error: Enter a positive number for the speed of the vehicle.");
				inputScanner.nextLine();
			}
		}
		while (errorVehicleSpeed);
			
		boolean errorAge = true;
		do
		{
			System.out.print("Enter age in years> ");
			if ((inputScanner.hasNextInt()))
			{
				age	= inputScanner.nextInt();
				errorAge = false;
			}
			else
			{
				System.out.println("Error: Enter a positive whole number for the age of the driver.");
				inputScanner.next();
			}
		}
		while (errorAge);
		
		boolean roadIsWetError = true;
		boolean roadIsWet = true;
		do
		{   
			
			System.out.print("Is the road wet (Yes/No)? ");
			String roadIsWetAnswer = inputScanner.next();
			roadIsWet = roadIsWetAnswer.equalsIgnoreCase("Yes");
			if (roadIsWetAnswer.equalsIgnoreCase("Yes"))
			{
				roadIsWet = true;
				roadIsWetError = false;
			}
			else if (roadIsWetAnswer.equalsIgnoreCase("No"))
			{
				roadIsWet = false;
				roadIsWetError = false;
			}
			else
			{
				System.out.printf("Error: You must enter either Yes or No.\n");
				inputScanner.nextLine();
			}
		}
		while (roadIsWetError);
		
		boolean roadIsIcyError = true;
		boolean roadIsIcy = true;
		do
		{
			System.out.print("Is the road icy (Yes/No)? ");
			String roadIsIcyAnswer = inputScanner.next();
			roadIsIcy = roadIsIcyAnswer.equalsIgnoreCase("Yes");
			if (roadIsIcyAnswer.equalsIgnoreCase("Yes"))
			{
				roadIsIcy = true;
				roadIsIcyError = false;
			}
			else if (roadIsIcyAnswer.equalsIgnoreCase("No"))
			{
				roadIsIcy = false;
				roadIsIcyError = false;
			}
			else
			{
				System.out.println("Error: You must enter either Yes or No");
				inputScanner.nextLine();
			}
		}
		while (roadIsIcyError);

	   
	   if(!roadIsIcy && !roadIsWet)
		 {
			 System.out.println("As the road is dry, the coefficient of friction is 0.8");
		 }
		 else if (roadIsWet && !roadIsIcy)
		 {
			 System.out.println("As the road is wet, the coefficient of friction is 0.4");
		 }
		 else if (roadIsWet && roadIsIcy)
		 {
			 System.out.println("As the road is icy and wet, the coefficient of friction is 0.1");
		 }
		
			
		inputScanner.close();
		
		System.out.printf("At a speed of %.1fkm/hr, a driver who is %d years old, the reaction distance is %.0fm,"
				+ " the braking distance is %.0fm, and so the stopping distance is %dm",
				vehicleSpeed, age, computeReactionDistance(vehicleSpeed, age), computeBrakingDistance(vehicleSpeed, roadIsIcy, roadIsWet),
				computeStoppingDistance(vehicleSpeed, age, roadIsIcy, roadIsWet));
			
	
     }
}
