ArrayList CountryList(String mySearch) // function creates arraylist of entries from a specific country
{
  String Country = mySearch;
  ArrayList<DPS> CountryAirCrafts = new ArrayList<DPS>();
    for(int i=0; i < AirCrafts.size(); i++)
  {
  String countryData = AirCrafts.get(i).state;
  if(countryData.equals(Country))
    {
      CountryAirCrafts.add(AirCrafts.get(i));
    }
}
return CountryAirCrafts;
}

 void seperateRegions(ArrayList<DPS> AirCrafts)
 {
   String country;
   for (int i = 1; i< AirCrafts.size(); i++)
   {
      country = AirCrafts.get(i).state; 
     if (country.equals("CN"))
        china.add(AirCrafts.get(i));
     else if (country.equals("UK"))
        UK.add(AirCrafts.get(i));
     else if (country.equals("US"))
        US.add(AirCrafts.get(i)); 
     else if (country.equals("SU") || country.equals("RU"))
        russiaSU.add(AirCrafts.get(i));
     else if (country.equals("TR") || country.equals("EU") || country.equals("EE") || country.equals("PL") || country.equals("HU") || country.equals("AT") ||
     country.equals("CZ") || country.equals("DK") || country.equals("BY") || country.equals("I") || country.equals("F") || country.equals("SI") ||
     country.equals("I-ESRO") || country.equals("I-ESA") || country.equals("UA") || country.equals("LT") || country.equals("I-EU") || country.equals("MC") || country.equals("RO")
     || country.equals("GR")|| country.equals("I-EUT")|| country.equals("I-EUM")|| country.equals("I-INM") || country.equals("I-ESRO"))
        EU.add(AirCrafts.get(i));
     else other.add(AirCrafts.get(i));
   }
   
 }

float averageMass(ArrayList<DPS> data )
{
  float average = 0;
  for (int i = 0; i < data.size(); i++)
  { 
    average += data.get(i).mass;
  }
  average = average / data.size();
  return average;
}

int averagePerigee(ArrayList<DPS> data )
{ 
  if (data.size() ==0)
  return -1;
  int average = 0;
  for (int i = 0; i < data.size(); i++)
  { 
    average += data.get(i).perigee;
  }
  average = average / data.size();
  return average;
}

int averageApogee(ArrayList<DPS> data )
{
  if (data.size() == 0)
  return 0;
  int average = 0;
  for (int i = 0; i < data.size(); i++)
  { 
    average += data.get(i).apogee;
  }
  average = average / data.size();
  return average;
}

float averageDiameter(ArrayList<DPS> data )
{
  float average = 0;
  int nullCount = 0;
  for (int i = 0; i < data.size(); i++)
  { 
    if(data.get(i).diameter != 0)
    average += data.get(i).diameter;
    else nullCount++;
  }
  average = average / (data.size() - nullCount);
  return average;
}

ArrayList<String> latestYear(ArrayList<String> Years)
{
  if (Years.size() == 0)
  return null;
  ArrayList<String> eLYears = new ArrayList<String>();
  String lYear= "";
  int current = parseInt(Years.get(0));
  int next = 0;
  for (int i = 1; i < Years.size(); i++)
  {
     next = parseInt(Years.get(i));
     if (next > current)
     current = next;
  }
  lYear = str(current);
  String eYear = "";
   current = parseInt(Years.get(0));
   next = 0;
  for (int i = 1; i < Years.size(); i++)
  {
     next = parseInt(Years.get(i));
     if (next < current)
     current = next;
  }
  eYear = str(current);
  eLYears.add(0, eYear);
  eLYears.add(1, lYear);
  return eLYears;
}

ArrayList<Integer> matchingValSh(ArrayList<String> labels, ArrayList<DPS> data)
{
  int capacity = labels.size();
  int val = 0;
  ArrayList<Integer> values = new ArrayList<>(capacity);
  for (int i = 0; i < capacity; i++)
  {
    for (int j = 0; j < data.size(); j++)
    {
     if(labels.get(i).equals(data.get(j).shape))
        val += 1;
    }
    values.add(i, val);
    val = 0;
  }
  return values;
}

ArrayList<Integer> matchingValY(ArrayList<String> labels, ArrayList<DPS> data)
{
  int capacity = labels.size();
  int val = 0;
  ArrayList<Integer> values = new ArrayList<>(capacity);
  for (int i = 0; i < capacity; i++)
  {
    for (int j = 0; j < data.size(); j++)
    {
     if(labels.get(i).equals(data.get(j).getLaunchYear()))
        val += 1;
    }
    values.add(i, val);
    val = 0;
  }
  return values;
}


String mostCommon(ArrayList<Integer> values, ArrayList<String> labels)
{
  if (values.size() == 0 || labels.size() == 0)
  return "no info available";
  String mostCommon = " ";
  int current = 1;
  for (int i = 0; i < labels.size(); i++)
  {
    int compare = values.get(i);
    if ( compare > current){
        current = compare;
    }
  }
  int j = values.indexOf(current);
  if (j != -1)
  mostCommon = labels.get(j);
  return mostCommon;
}

ArrayList<String> allShapes(ArrayList<DPS> dataSet)
{
   String currentShape = "Cyl";
   String NULL = "-";
   ArrayList<String> shapes = new ArrayList<String>();
   shapes.add(currentShape);
   shapes.add("Sphere");
   boolean repeat = false;
   for (int j = 0; j < dataSet.size(); j++)
   {
   for (int i = 0; i < shapes.size(); i++)
   {
      if (dataSet.get(j).shape.equals(shapes.get(i)))
      repeat = true;
   }
   if(!repeat && !dataSet.get(j).shape.equals(NULL))
   shapes.add(dataSet.get(j).shape);
   repeat = false;
   }
   return shapes;
}

ArrayList<String> allYears(ArrayList<DPS> dataSet)
{
   String currentYear = "1500";
   ArrayList<String> allYears = new ArrayList<String>();
   allYears.add(currentYear);
   boolean repeat = false;
   for (int j = 0; j < dataSet.size(); j++)
   {
   for (int i = 0; i < allYears.size(); i++)
   {
      if (dataSet.get(j).getLaunchYear().equals(allYears.get(i)))
      repeat = true;
   }
   if(!repeat)
   allYears.add(dataSet.get(j).getLaunchYear());
   repeat = false;
   }
   allYears.remove("1500");
   return allYears;
}

ArrayList queryObjectsByYearRange(ArrayList<DPS> dataSet) // returns arraylist of years that contain a launch from the data set
{
   ArrayList<String> Years = new ArrayList<String>();
   Years.set(0, "1850");
   Years.set(1, "1851");
   for (int j = 0; j < dataSet.size(); j++)
   {
   for (int i = 0; i < Years.size(); i++)
   {
      if (!dataSet.get(j).getLaunchYear().equals(Years.get(i)))
      Years.add(dataSet.get(j).getLaunchYear());
   }
   }
   Years.remove("1850");
   Years.remove("1851");
   return Years;
}


ArrayList nameSearch(String mySearch, ArrayList<DPS> AirCrafts) //function returns all data points that match the search name
{
  ArrayList<DPS> AircraftMatches = new ArrayList<DPS>();
  String name = mySearch;
    for(int i=0; i < AirCrafts.size(); i++)
  {
  String Data = AirCrafts.get(i).name;
  if(Data.equals(name))
    {
      AircraftMatches.add(AirCrafts.get(i));
    }
}
  return AircraftMatches;
}
void allData(String[] lines){
for (int i = 0; i < lines.length; i++) // for loop creating a new instance of the DPS class and storing its data within the class
  {
    DPS AirCraftData = new DPS(lines[i]);
    String[] dataPieces = split(lines[i], TAB); // seperating the data into an array
    if (dataPieces.length == 41)
     AirCraftData.dataDividor(dataPieces);
     AirCrafts.add(AirCraftData); // adding each new instance to an arrayList (F.O)
  }
}
