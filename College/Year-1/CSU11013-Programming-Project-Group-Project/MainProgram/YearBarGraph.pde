void yearBarGraph( int startingIndex, int endingIndex) // draws bar chart given certain data range
{
  for (int i = startingIndex; i < endingIndex; i++)
  {
    if ( AirCrafts.get(i).getLaunchYear().equals("1965") )
    {
      numLaunches[0] += 1;
    } else if ( AirCrafts.get(i).getLaunchYear().equals("1964") )
    {
      numLaunches[1] += 1;
    } else if ( AirCrafts.get(i).getLaunchYear().equals("1963") )
    {
      numLaunches[2] += 1;
    } else if ( AirCrafts.get(i).getLaunchYear().equals("1962") )
    {
      numLaunches[3] += 1;
    } else if ( AirCrafts.get(i).getLaunchYear().equals("1961") )
    {
      numLaunches[4] += 1;
    } else if ( AirCrafts.get(i).getLaunchYear().equals("1960") )
    {
      numLaunches[5] += 1;
    }
  }

  float u = map(numLaunches[0], 0, 1000, 0, 500);
  rect(100, 450-u, 50, u);
  text(numLaunches[0], 100, 475);
  text("1965", 100, 450-u-20);


  float s = map(numLaunches[1], 0, 1000, 0, 500);
  rect(250, 450-s, 50, s);
  text(numLaunches[1], 250, 475);
  text("1964", 250, 450-s-20);


  float c = map(numLaunches[2], 0, 1000, 0, 500);
  rect( 400, 450-c, 50, c);
  text(numLaunches[2], 400, 475);
  text("1963", 400, 450-c-20);


  float k = map(numLaunches[3], 0, 1000, 0, 500);
  rect( 550, 450-k, 50, k);
  text(numLaunches[3], 550, 475);
  text("1962", 550, 450-k-20);


  float i = map(numLaunches[4], 0, 1000, 0, 500);
  rect( 700, 450-i, 50, i);
  text(numLaunches[4], 700, 475);
  text("1961", 700, 450-i-20);
  
  float j = map(numLaunches[5], 0, 1000, 0, 500);
  rect( 800, 450-j, 50, j);
  text(numLaunches[5], 800, 475);
  text("1960", 800, 450-j-20);
  
}
