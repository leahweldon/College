void DrawBarGraph(ArrayList<String> labels, ArrayList<Integer> values, float scaleFactor)
{
  int xpos = 100; int ypos = 450;
  for (int i = 0; i < labels.size(); i++)
  {
    if(values.size() == 0)
    println("no entries");
    else{
    float u = values.get(i);
    u = u*scaleFactor;
    rect(xpos, ypos-u, 20, u);
    text(values.get(i), xpos, 475);
    text(labels.get(i), xpos, 450-u-20);
    xpos+= 100;
  }
  }
}

void generalYears(ArrayList<String> empty)
{
  empty.add("1940-1950");
  empty.add("1950-1955");
  empty.add("1955-1960");
  empty.add("1960-1965");
  empty.add("1965-1970");
  empty.add("1970-1975");
  empty.add("1975-1980");
  empty.add("1980-1985");
  empty.add("1985-1990");
  empty.add("1990-1995");
}

void Regions(ArrayList<String> empty)
{
  empty.add("EU");
  empty.add("RUSSIA");
  empty.add("CHINA");
  empty.add("UK");
  empty.add("US");
  empty.add("OTHER");
}

ArrayList<Integer> matchingYearVal(ArrayList<String> labels, ArrayList<DPS> data)
{
  int capacity = labels.size();
  int startB = 1945;
  int endB =  1950;
  ArrayList<Integer> values = new ArrayList<Integer>(capacity);
  for (int j = 0; j < labels.size(); j++)
  {
     int count = 0;
  for (int i = 0; i < data.size(); i++)
  {
    int currentYear = parseInt(data.get(i).getLaunchYear());
       if (currentYear >= startB & currentYear < endB)
       count++;
  }
    values.add(count);
    startB += 5;
    endB+= 5;
  }
  return values;
}

ArrayList<Integer> RegionValues( ArrayList<DPS> EU, ArrayList<DPS> russia, ArrayList<DPS> china,ArrayList<DPS> uk, ArrayList<DPS> us,   ArrayList<DPS> other )
{
  ArrayList<Integer> values = new ArrayList<Integer>();
  values.add(EU.size());
  values.add(russia.size());
  values.add(china.size());
  values.add(uk.size());
  values.add(us.size());
  values.add(other.size());
  return values;
}
