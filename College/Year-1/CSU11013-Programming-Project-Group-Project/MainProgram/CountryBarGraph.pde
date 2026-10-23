// Bar Chart of number of aircrafts from pecific countries(E.B)
int UsCount = 0;
int SuCount = 0;
int IndiaCount = 0;
int UkCount = 0;
int CaCount = 0;


void countCountry(){
  
  for(int i=0; i<AirCrafts.size(); i++)
  {
  String countryData = AirCrafts.get(i).state;

  if(countryData.equals("US"))
    {
      UsCount++;
    }
  if( countryData.equals("SU"))
  {
    SuCount++;
  }
  if(countryData.equals("CA")){
    CaCount++;
  }
  if(countryData.equals("UK")){
    UkCount++;
  } 
  if(countryData.equals("I")){
    IndiaCount++;
  }
}

}



public void drawCountryChart(){

 background(0);
  textSize(20);
  for(int i=0; i<AirCrafts.size(); i++)
  {
  String countryData = AirCrafts.get(i).state;

  if(countryData.equals("US"))
    {
      UsCount++;
    }
  if( countryData.equals("SU"))
  {
    SuCount++;
  }
  if(countryData.equals("CA")){
    CaCount++;
  }
  if(countryData.equals("UK")){
    UkCount++;
  } 
  if(countryData.equals("I")){
    IndiaCount++;}
  }
  float u = map(UsCount, 0, 1000, 0, 500);
  rect(100, 450-u, 50, u);
  text(UsCount, 100, 475);
  text("US", 100, 450-u-20);


  float s = map(SuCount, 0, 1000, 0, 500);
  rect(250, 450-s, 50, s);
  text(SuCount, 250, 475);
  text("SU", 250, 450-s-20);


  float c = map(CaCount, 0, 1000, 0, 500);
  rect( 400, 450-c, 50, c);
  text(CaCount, 400, 475);
  text("CA", 400, 450-c-20);


  float k = map(UkCount, 0, 1000, 0, 500);
  rect( 550, 450-k, 50, k);
  text(UkCount, 550, 475);
  text("UK", 550, 450-k-20);


  float i = map(IndiaCount, 0, 1000, 0, 500);
  rect( 700, 450-i, 50, i);
  text(IndiaCount, 700, 475);
  text("I", 700, 450-i-20);

}
