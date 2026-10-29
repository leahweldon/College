import java.util.Scanner;

public class WizardCurrency {
	
	public static final int POUNDS_TO_PENCE_CONVERSION = 100;
	public static final double ONE_PENCE_IN_KNUTS = 1.627254509;
	public static final int ONE_GALLEON_IN_KNUTS = 493;
	public static final int ONE_SICKLE_IN_KNUTS = 29;
	public static final double GIVEN_PENCE_VALUE =  499.0;
	public static final double KNUTS_IN_GIVEN_PENCE_VALUE = 812.0;
	
	public static int convertGBPToKnuts( int pounds, int pence ) 
	{
		int poundsToPence = pounds * POUNDS_TO_PENCE_CONVERSION;
		int totalPounds = poundsToPence + pence;
		int totalKnuts = (int) Math.round(totalPounds * ONE_PENCE_IN_KNUTS);
		return (int)totalKnuts;	
	}
	
	public static String convertKnutsToWizardingCurrency( int totalKnuts )
	{
		int numberOfGalleons = 0;
		int numberOfSickles = 0;
		int numberOfKnuts = 0;
		if (totalKnuts >= ONE_GALLEON_IN_KNUTS)
		{
			numberOfGalleons = totalKnuts / ONE_GALLEON_IN_KNUTS;
			int remainderFromGalleons = totalKnuts % ONE_GALLEON_IN_KNUTS;
			numberOfSickles = remainderFromGalleons / ONE_SICKLE_IN_KNUTS;
			int remainderFromSickles = remainderFromGalleons % ONE_SICKLE_IN_KNUTS;
			numberOfKnuts = remainderFromSickles;
				
		}
		else if ((totalKnuts < ONE_GALLEON_IN_KNUTS) && (totalKnuts >= ONE_SICKLE_IN_KNUTS ))
		{
			numberOfGalleons = 0;
			numberOfSickles = totalKnuts / ONE_SICKLE_IN_KNUTS;
			int remainderFromSickles = totalKnuts % ONE_SICKLE_IN_KNUTS;
			numberOfKnuts = remainderFromSickles;
			
		}
		else if (totalKnuts < ONE_SICKLE_IN_KNUTS)
		{
			numberOfGalleons = 0;
			numberOfSickles = 0;
			numberOfKnuts = totalKnuts;
		}
		return String.format("HP%d:%d:%d", numberOfGalleons, numberOfSickles, numberOfKnuts);
	}
	
	public static String convertGBPToWizardingCurrency( int pounds, int pence )
	{
		int poundsToPence = pounds * POUNDS_TO_PENCE_CONVERSION;
		int totalPounds = poundsToPence + pence;
		int totalKnuts = (int) Math.round(totalPounds * ONE_PENCE_IN_KNUTS);
		
		int numberOfGalleons = 0;
		int numberOfSickles = 0;
		int numberOfKnuts = 0;
		
			numberOfGalleons = totalKnuts / ONE_GALLEON_IN_KNUTS;
			int remainderFromGalleons = totalKnuts % ONE_GALLEON_IN_KNUTS;
			numberOfSickles = remainderFromGalleons / ONE_SICKLE_IN_KNUTS;
			int remainderFromSickles = remainderFromGalleons % ONE_SICKLE_IN_KNUTS;
			numberOfKnuts = remainderFromSickles;
		
		return String.format("HP%d:%d:%d", numberOfGalleons, numberOfSickles, numberOfKnuts);	
	}

	public static int convertWizardingCurrencyToKnuts( int numGalleons, int numSickles, int numKnuts )
	{
		int galleonsToKnuts = numGalleons * ONE_GALLEON_IN_KNUTS;
		int sicklesToKnuts = numSickles * ONE_SICKLE_IN_KNUTS;
		int totalKnuts = galleonsToKnuts + sicklesToKnuts + numKnuts;
		return (int)totalKnuts;
	}
		
	public static int convertWizardingCurrencyToPence( int numGalleons, int numSickles, int numKnuts )
	{
		double galleonsToKnuts = numGalleons * ONE_GALLEON_IN_KNUTS;
		double sicklesToKnuts = numSickles * ONE_SICKLE_IN_KNUTS;
		double totalKnuts = galleonsToKnuts + sicklesToKnuts + numKnuts;
		double pence = Math.round((double)(totalKnuts * (GIVEN_PENCE_VALUE / KNUTS_IN_GIVEN_PENCE_VALUE)));
		return (int)pence;
	}
	
	public static double getNumberFromUser( String prompt, String errorMessage, Scanner input, boolean integerRequired )
	{
		boolean stop = false;
		double number = 0;
		
		while(!stop)
		{
			String wrongInput = "";
			System.out.print(prompt);
			if ( integerRequired && input.hasNextInt())
			{
				number = (double)(input.nextInt());
				stop = true;
			}
			else if (input.hasNextDouble() && !integerRequired)
			{
				number = input.nextDouble();
				stop = true;
			}
			else
			{
				System.out.print( errorMessage);
				wrongInput = input.next();
			}
		}
		return number;
	}
		
	public static void main(String[] args) {
		Scanner input = new Scanner( System.in );
		int userSubmittedNumber = 0;
		
		while (userSubmittedNumber != 4 )
		{
			String prompt = ("1. Convert Wizarding Currency To GBP\n" + "2. Convert Knuts To Wizarding Currency and GBP\n"
					+ "3. Convert GBP to Wizarding Currency\n" + "4. Quit\n" + "Select function>");
			
			String errorMessage = ("Error: Invalid selection.\n");
			
			boolean integerRequired = true;
			userSubmittedNumber = (int)(getNumberFromUser(prompt, errorMessage, input, integerRequired ));
			
			switch (userSubmittedNumber)
			{
			case 1:
				integerRequired = true;
				prompt = ("Enter the number of Galleons >");
				errorMessage = ("Error: The number of Galleons should be an integer (e.g. 3)\n");
				int galleons = (int)(getNumberFromUser(prompt, errorMessage, input, integerRequired ));
				prompt = ("Enter the number of Sickles >");
				errorMessage = ("Error: The number of Sickles should be an integer (e.g. 5)\n");
				int sickles = (int)(getNumberFromUser(prompt, errorMessage, input, integerRequired ));
				prompt = ("Enter the number of Knuts >");
				errorMessage = ("Error: The number of Knuts should be an integer (e.g. 12)\n");
				int knuts = (int)(getNumberFromUser(prompt, errorMessage, input, integerRequired ));
				
				double moneyConversion = (double)(convertWizardingCurrencyToPence(galleons, sickles, knuts ));
				moneyConversion = (moneyConversion / POUNDS_TO_PENCE_CONVERSION);
				
				System.out.println("In British Pounds " + 
				convertKnutsToWizardingCurrency(convertWizardingCurrencyToKnuts(galleons,sickles, knuts )) +
				" is GBP" + moneyConversion);
				break;
			case 2:
				integerRequired = true;
				prompt = ("Enter the number of Knuts >");
				errorMessage = ("Error: The number of Knuts should be an integer (e.g. 56)\n");
				int totalKnuts = (int)(getNumberFromUser(prompt, errorMessage, input, integerRequired ));
				
				moneyConversion = (double)(convertWizardingCurrencyToPence(0, 0, totalKnuts ));
				moneyConversion = (moneyConversion / POUNDS_TO_PENCE_CONVERSION);
				
				System.out.println(totalKnuts + " knuts is " + convertKnutsToWizardingCurrency(totalKnuts) + " is equal to GBP" +
				moneyConversion);
				break;
			case 3:
				integerRequired = false;
				prompt = ("Enter the number of British pounds and pence (e.g. 1.24) >");
				errorMessage = ("Error: Invalid number of British pounds and pence\n");
				double poundsAndPence = (double)(getNumberFromUser(prompt, errorMessage, input, integerRequired ));
				
				int pounds = (int) (poundsAndPence);
				int pence = (int) ((poundsAndPence*POUNDS_TO_PENCE_CONVERSION) % POUNDS_TO_PENCE_CONVERSION);
				
				System.out.println("In wizarding currency GBP" + poundsAndPence + " is " + convertGBPToWizardingCurrency( pounds, pence ));
				break;
			default:
		        System.out.println();
		        break;
		     }

	    }

     }
  }
