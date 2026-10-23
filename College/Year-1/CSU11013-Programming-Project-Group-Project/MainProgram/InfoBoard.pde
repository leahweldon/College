class infoBlock
{
  float avgMass;
  float avgDiam;
  String earliestYear;
  int avgPerigee;
  int avgApogee;
  String region;
  String latestYear;
  String shape;
  String mostLaunchY;
  ArrayList<String> allShapes;
  ArrayList<String> eLYears;
  ArrayList<String> allYears;
  ArrayList<Integer> shapeValues;
  ArrayList<Integer> yearValues;
  
 infoBlock(ArrayList<DPS> region, String regionName)
  {
    this.avgDiam = averageDiameter(region);
    this.avgMass = averageMass(region);
    this.avgPerigee = averagePerigee(region);
    this.avgApogee = averageApogee(region);
    this.region = regionName;
    this.allShapes = allShapes(region);
    this.allYears = allYears(region);
    this.eLYears = latestYear(allYears);
    if (eLYears != null){
    this.earliestYear = eLYears.get(0);
    this.latestYear = eLYears.get(1);
    }
    this.shapeValues = matchingValSh( allShapes, region);
    this.shape = mostCommon( shapeValues,  allShapes);
    this.yearValues = matchingValY( allYears, region);
    this.mostLaunchY = mostCommon( yearValues,  allYears);
  }
  
  String regionSummary()
{
  String formatStr = "";
  String perigee = str(avgPerigee);String apogee =  str(avgApogee);
  String mass =    str(avgMass);   String diam =    str(avgDiam);
  formatStr = "Region: " + region + "\n" + "Earliest Launch Year: " + earliestYear + "\n" + "Most Recent Launch: " + latestYear + "\n" + "Year with most Launches: " + mostLaunchY +
  "\n" +  "Most Common Shape: " + shape + "\n" +  "Average Mass: "  + mass + "\n" + "Average Diameter: " + diam + "\n" + "Average Perigee: " + perigee + "\n" + "Average Apogee: " + apogee;                                                                                                                           ;
  return formatStr;
}
  
}
