import java.util.Scanner;

public class MarksRemapper {
	
	public static double determineAverage( double[] arrayOfNumbers )
	{
		double sum = 0;
		if (arrayOfNumbers != null)
		{
			for (int i = 0; i < arrayOfNumbers.length; i++)
				sum += arrayOfNumbers[i];
			if (arrayOfNumbers.length != 0)
			{
				double average = sum / arrayOfNumbers.length;
				return average;
			}
			else
			{
				return 0.0;
			}
		}
		else
		{
			return 0.0;
		}
	}

	public static double determineStandardDeviation( double[] arrayOfNumbers, double average )
	{
		double standardDeviation = 0;
		double variance = 0;
		if (arrayOfNumbers != null)
		{
			for (int i = 0; i < arrayOfNumbers.length; i++)
				variance += (arrayOfNumbers[i]-average)*(arrayOfNumbers[i]-average);
			if (arrayOfNumbers.length != 0)
			{
				variance = variance / arrayOfNumbers.length;
				standardDeviation =  Math.sqrt( variance );
				return standardDeviation;
			}
			else
			{
				return 0.0;
			}
		}
		else
		{
			return 0.0;
		}
	}
	
	public static boolean modifyAllMarks( double[] arrayOfMarks, double desiredAverage, double desiredStandardDeviation )
	{
		if (arrayOfMarks != null)
		{
			double[] newArray = new double [arrayOfMarks.length];
			double oldAverage = determineAverage(arrayOfMarks);
			double oldStandardDeviation = determineStandardDeviation(arrayOfMarks, oldAverage);
			for ( int index = 0; index < arrayOfMarks.length; index++)
			{
				double oldMark = arrayOfMarks[index];
				double newMark = 0;
				
				if (oldStandardDeviation != 0)
					newMark = desiredAverage + (oldMark - oldAverage)*desiredStandardDeviation/oldStandardDeviation;
				else
					newMark = desiredAverage + (oldMark - oldAverage)*desiredStandardDeviation;
				
				if (newMark > 100)
					newMark = 100;
				else if (newMark < 0)
					newMark = 0;
				newArray[index] = newMark;
				System.out.print(oldMark + "->");
				System.out.printf("%.1f",newMark);
				
				if (index != arrayOfMarks.length-1)
					System.out.print(", ");
			}
			System.out.println();
			if (arrayOfMarks != null)
				System.arraycopy(newArray, 0, arrayOfMarks, 0, newArray.length);
			return true;
		}
		else
			return false;
	}
	public static void main(String[] args) {
		
		System.out.print("Enter all percentages (separated by spaces):");
		Scanner input = new Scanner( System.in );
		String myLine = input.nextLine();
	    Scanner inputLine = new Scanner(myLine);
		double [] arrayOfMarks = null;
		
		while(inputLine.hasNextDouble() || inputLine.hasNext())
		{
			if (inputLine.hasNextDouble())
			{
				double mark = inputLine.nextDouble();
				double[] newArray = new double[(arrayOfMarks == null) ? 1 : arrayOfMarks.length+1];
				if (arrayOfMarks !=  null)
					System.arraycopy(arrayOfMarks, 0, newArray, 0, arrayOfMarks.length);
				newArray[newArray.length-1] = mark;
				arrayOfMarks = newArray;
			}
			else
			{
				String notNumber = inputLine.next();
				System.out.println("Error: " + notNumber + " is not a valid number.");
			}
		}
		double originalAverage = determineAverage(arrayOfMarks);
		double originalStandardDeviation = determineStandardDeviation(arrayOfMarks, originalAverage);
		if (arrayOfMarks != null)
		{
			System.out.printf("The original average was %.1f and the standard deviation was %.1f\n", originalAverage, originalStandardDeviation);
			boolean modified = modifyAllMarks (arrayOfMarks, 60, 20);
			double newAverage = determineAverage(arrayOfMarks);
			double newStandardDeviation = determineStandardDeviation(arrayOfMarks, newAverage);
			System.out.printf("The new average is %.1f and the new standard deviation is %.1f", newAverage, newStandardDeviation);
		}
	    input.close();
	    inputLine.close();
	}

}
