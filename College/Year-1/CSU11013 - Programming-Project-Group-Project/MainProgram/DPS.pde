class DPS { // datapointstorage Class to hold and seperate data (F.O)
  String dataLine ="";
  String[] dataPieces;
  String name;
  String number;
  String Ldate;
  String launchYear;
  String country;
  String state;
  float mass;
  float diameter;
  int perigee;
  int apogee;
  String shape;
  
  public DPS(String x)
  {
    dataLine = x;
  }

  public void dataDividor( String[] dataPieces)
  {
    this.dataPieces = dataPieces;
    this.name = dataPieces[4];
    this.number = dataPieces[0];
    this.Ldate = dataPieces[6];
    this.state = dataPieces[14];
    this.country = dataPieces[14];
    this.shape = dataPieces[30];
    this.mass = float(dataPieces[18]);
    this.apogee = parseInt(dataPieces[34]);
    this.perigee = parseInt(dataPieces[32]);
    this.diameter = float(dataPieces[26]);
    //int newNumber = Integer.valueOf(number);
  }

  public String getLaunchYear()
  {
    String[] date = split(Ldate, ' ');
    String launchYear = date[0];
    return launchYear;
  }
}
