//ArrayList<Cube> cubes; // Calls the array of cubes.
//float wheelCount = 0; // Counts the number of scrolls in.
//float event = 0; // Detects a scroll in and stores it.
//float camXPos = 150.0; // Camera X Position, with initial view.
//float camYPos = -100.0; // Camera Y Position, with initial view.
//float camZPos = 100.0; // Camera Z Position, with initial view.

ArrayList widgetList;
ArrayList<DPS> data;
Star[] stars = new Star[1000];
float speed;
PFont stdFont;
int k=0 ;
boolean keyreleased;
TextBox USTextBox;
TextBox EUTextBox;
TextBox russiaSUTextBox;
TextBox UKTextBox;
TextBox chinaTextBox;
infoBlock USBlock;
infoBlock UKBlock;
infoBlock russiaSUBlock;
infoBlock EUBlock;
infoBlock chinaBlock;
TextWidget textedit;
TextWidget actionMade;
TextWidget textedit5;
TextWidget actionMade5;
TextWidget textedit6;
TextWidget actionMade6;
TextWidget textedit7;
TextWidget actionMade7;
String currentInput;

//BarChart bar = new BarChart();
ArrayList<String> allYears = new ArrayList<String>();
ArrayList<String> allRegions = new ArrayList<String>();
final int EVENT_NULL=0;
final int EVENT_BUTTON1=1;
final int EVENT_FORWARD=2;
final int EVENT_BUTTON9= 9;
final int EVENT_BUTTON2=3;
final int EVENT_BACKWARD=4;
final int EVENT_BUTTON10= 10;
final int EVENT_BUTTON5 = 5;
final int EVENT_BUTTON6 = 6;
final int EVENT_BUTTON11 = 11;
final int EVENT_BUTTON14 = 14;
final int EVENT_BUTTON7 = 7;
final int EVENT_BUTTON8 = 8;
final int EVENT_BUTTON12 = 12;
final int EVENT_BUTTON13 = 13;
final int EVENT_BUTTON15 = 15;

static final int TEXT_WIDGET = 1;
static final int TEXT_WIDGET5 = 2;
static final int TEXT_WIDGET6 = 3;
static final int TEXT_WIDGET7 = 4;

int flagHeight = 80;
int USposx = 100;
int UKposx = 350;
int EUposx = 175;
int chinaposx = 500;
int russiaSUposx = 300;
int flagWidth= 100;
int USposy = 100;
int UKposY= 300;
int EUposy = 300;
int chinaposy = 100;
int russiaSUposy = 100;
Screen currentScreen, homepage, infoB2, BarScreen, screen4, screen5, screen6;
ArrayList<DPS> EU = new ArrayList<DPS>();
ArrayList<DPS> china = new ArrayList<DPS>();
ArrayList<DPS> russiaSU = new ArrayList<DPS>();
ArrayList<DPS> AirCrafts = new ArrayList<DPS>();
ArrayList<DPS> US = new ArrayList<DPS>();// arrayList of DPS objects (F.O)
ArrayList<DPS> other = new ArrayList<DPS>();
ArrayList<DPS> UK = new ArrayList<DPS>();
ArrayList<Integer> YearChartValues = new ArrayList<Integer>();
ArrayList<Integer> RegionChartValues = new ArrayList<Integer>();
PFont body;
String[] years = {"1965", "1964", "1963", "1962", "1961", "1960"};
int[] numLaunches = new int[6];
PImage USF;
PImage CF;
PImage UKF;
PImage bGround;
PImage bGround2;
PImage EUF;
PImage SUF;
PImage infoBG;
void setup() {
  USF = loadImage("USFlag.jpg");
  CF = loadImage("china.png");
  UKF = loadImage("UKFlag.png");
  SUF = loadImage("SU.png");
  EUF = loadImage("EU.png");
  infoBG = loadImage("outerSpace.jpg");
  bGround = loadImage("space.jpg");
  bGround2 = loadImage("galaxy.jpeg");
  bGround.resize(1000, 500);
  bGround2.resize(1000, 500);
  infoBG.resize(1000, 500);
  USF.resize(flagWidth, flagHeight);
  EUF.resize(flagWidth, flagHeight);
  CF.resize(flagWidth, flagHeight);
  UKF.resize(flagWidth, flagHeight);
  SUF.resize(flagWidth, flagHeight);
   //cubes = new ArrayList<Cube>(); 
  size(1000, 500, P3D);
  for (int i = 0; i <stars.length; i++) {
    stars[i]= new Star();
  }
  Widget PCW3, BCW1, FW2, BW4, IBW5, BCWY, BCWC, BCWChina, BCWUS, BCWEU, BCWOther, BCWUK, BCWSU;
  IBW5=new Widget(350, 250, 180, 40,
    "InfoBoard", color(#FF9900), stdFont, EVENT_BUTTON6);

  PCW3=new Widget(350, 300, 180, 40,
    "PieChart", color(255, 200, 0), stdFont, EVENT_BUTTON5);

  BCW1=new Widget(350, 350, 180, 40,
    "BarChart", color(255, 200, 200), stdFont, EVENT_BUTTON1);

  FW2=new Widget(800, 400, 180, 40,
    "Forward", color(0, 200, 0), stdFont, EVENT_FORWARD);

  BW4 = new Widget(400, 10, 180, 40,
    "HomePage", color(0, 200, 200), stdFont, EVENT_BACKWARD);

  BCWY=new Widget(300, 200, 180, 40,
    "Country Bar Chart", color(255, 200, 200), stdFont, EVENT_BUTTON7);

  BCWC=new Widget(500, 200, 180, 40,
    "Year Bar Chart", color(255, 200, 200), stdFont, EVENT_BUTTON8);

  BCWChina=new Widget(20, 10, 100, 40,
    "China", color(255, 200, 200), stdFont, EVENT_BUTTON9); // red
  BCWUK=new Widget(275, 10, 100, 40,
    "UK", color(255, 200, 200), stdFont, EVENT_BUTTON10); // r
  BCWSU=new Widget(600, 10, 100, 40,
    "Soviet Union", color(255, 200, 200), stdFont, EVENT_BUTTON11); // r
  BCWEU=new Widget(725, 10, 100, 40,
    "European Union", color(255, 200, 200), stdFont, EVENT_BUTTON12); // r
  BCWOther=new Widget(850, 10, 100, 40,
    "Miscellaneous", color(255, 200, 200), stdFont, EVENT_BUTTON13); // r
  BCWUS =new Widget(150, 10, 100, 40,
    "United States", color(255, 200, 200), stdFont, EVENT_BUTTON14);

  textedit = new TextWidget(40, 80, 145, 45, "Search for a list", color(178, 190, 181), stdFont, TEXT_WIDGET, 14);
  textedit5 = new TextWidget(550, 220, 145, 45, "", color(#4F4AF5), stdFont, TEXT_WIDGET, 14); // Russia
  textedit6 = new TextWidget(550, 220, 145, 45, "", color(#4F4AF5), stdFont, TEXT_WIDGET, 14); // USA
  textedit7 = new TextWidget(550, 220, 145, 45, "", color(#4F4AF5), stdFont, TEXT_WIDGET, 14); // China

  homepage = new Screen(color(100), bGround2);
  infoB2 = new Screen(color(100), infoBG);
  BarScreen  = new Screen(color(100), bGround);
  screen4 = new Screen(color(100), bGround);
  screen5 = new Screen(color(100), bGround);
  screen6 = new Screen(color(100), bGround);

  homepage.add(BCW1);
  homepage.add(FW2);
  homepage.add(PCW3);
  homepage.add(IBW5);
  //homepage.add(textedit);
  infoB2.add(BW4);
  BarScreen.add(BW4);
  BarScreen.add(BCWY);
  BarScreen.add(BCWC);
  screen4.add(BW4);
  screen5.add(BCWChina);
  screen5.add(BCWUK);
  screen5.add(BCWUS);
  screen5.add(BW4);
  screen5.add(BCWEU);
  screen5.add(BCWSU);
  screen5.add(BCWOther);
  screen6.add(BW4);
  currentScreen = homepage;
  actionMade = null;
  actionMade5 = null;
  actionMade6 = null;
  actionMade7 = null;

  widgetList = new ArrayList();
  widgetList.add(BCW1);
  widgetList.add(FW2);
  widgetList.add(PCW3);
  widgetList.add(BW4);
  widgetList.add(IBW5);
  widgetList.add(textedit);
  widgetList.add(textedit5);
  widgetList.add(textedit6);
  widgetList.add(textedit7);
  String[] lines = loadStrings("gcat1k.tsv");
  allData(lines);
  seperateRegions(AirCrafts);
  USBlock = new infoBlock(US, "United States");
  EUBlock = new  infoBlock(EU, "European Union");
  russiaSUBlock = new infoBlock(russiaSU, "Soviet Union");
  chinaBlock = new infoBlock(china, "China");
  UKBlock = new infoBlock(UK, "United Kingdom");
  USTextBox = new TextBox(630, 30, 300, 300, USBlock.regionSummary());
  EUTextBox = new TextBox(630, 30, 300, 300, EUBlock.regionSummary());
  russiaSUTextBox = new TextBox(630, 30, 300, 300, russiaSUBlock.regionSummary());
  UKTextBox =  new TextBox(630, 30, 300, 300, UKBlock.regionSummary());
  chinaTextBox = new TextBox(630, 30, 300, 300, chinaBlock.regionSummary());
  //bar.countCountry();
  generalYears(allYears);
  Regions(allRegions);
  RegionChartValues = RegionValues(  EU, russiaSU, china, UK, US, other );
}

void draw()
{
  currentScreen.draw();

  if ( currentScreen == homepage) {
    speed = map(mouseX, 0, width, 0, 20);
    //background(0);
    translate(width/2, height/2);
    for (int i = 0; i <stars.length; i++) {
      stars[i].update();
      stars[i].show();
    }
  }
  if (currentScreen == infoB2) {
    image(USF, 100, 100);
    image(SUF, 300, 100);
    image(CF, 500, 100);
    image(EUF, 175, 300);
    image(UKF, 350, 300);
    flagHover();
  }
  if (currentScreen == screen4) {
    DrawBarGraph(allRegions, RegionChartValues, 0.25);
  }
  if (currentScreen == screen5) {

    DrawBarGraph(allYears, YearChartValues, 0.25);
  }

  //if (currentScreen == screen6) {
    //background(0); //Redraws background in order to prevent trails.

    //float xSum = 0;
    //float ySum = 0;
    //float zSum = 0;
    //for (int i = 1; i <= 12; i++) {

     // xSum = xSum + float([16]);
     // ySum = ySum +float(data[i][17]);
     // zSum = zSum +float(data[i][18]);
    //}

    //This section zooms in and out towards the origin.
   // if (wheelCount > 0) {
   //   event = event + wheelCount*3; // Change the coefficient to change speed.
   //   camera(event+600, 0.0, 0.0, xSum, ySum, zSum, 0.0, 1.0, 0.0);
      //Previous line positions camera.
   //  wheelCount = 0;
   // }
//if (wheelCount <= 0) {
    //  event = event + wheelCount*3; // Change it here too to the same value.
    //  camera(event+600, 0, 0, -xSum, -ySum, -zSum, 0.0, 1.0, 0.0);
      //Previous line positions camera.
     // wheelCount = 0;
   // }
    // End of zoom section.

    // This section defines keyboard navigation.

   // if (keyPressed) {
      //if (key == 'w' || key == 'W') {
      //  camXPos = camXPos + 0.01;
     // }
    //  if (key == 's' || key == 'S') {
    //    camXPos = camXPos - 0.01;
    //  }
    //  if (key == 'a' || key == 'A') {
    //    camYPos = camYPos + 0.01;
    //  }
    //  if (key == 'd' || key == 'D') {
    //    camYPos = camYPos - 0.01;
    //  }
    //  if (key == 'q' || key == 'Q') {
    //    camZPos = camZPos + 0.01;
    //  }
    //  if (key == 'e' || key == 'E') {
     //   camZPos = camZPos - 0.01;
     // }
     // if (key == 'r' || key == 'R') { //Resets camera view to default.
     //   camXPos = 150.0;
     //   camYPos = -100.0;
     //   camZPos = 100.0;
      //  event = 0;
     // }
   // }

  //  rotateX(camXPos); //These are what actually rotate the view.
 //  rotateY(camYPos);
   // rotateZ(camZPos);
    
    
   //  colorMode(HSB, 100); //Sets color mode to HSB from RGB in order to allow easier
                       // color cycling of the cubes.

 // for (int i = 1; i <= 12; i++) {
  //  float xPos = float(data[i][16]);
   // float yPos = float(data[i][17]);
   // float zPos = float(data[i][18]);    
   // float newXPos = map(xPos, 0, 1, 0, 300);
   // float newYPos = map(yPos, 0, 1, 0, 300);
   // float newZPos = map(zPos, 0, 1, 0, 300);
   // float cubeHue = float(data[i][3]);
   // cubeHue = map(cubeHue, 21, 38, 1, 90);
    
   // String fullName = data[i][1]+ " " + data[i][2];
   // String playerData = "Age: " + int(data[i][3]) + " FG%: " + data[i][16] + " 3P%: " + data[i][17] + " FT%: " + data[i][18];

   // cubes.add(new Cube(playerData, fullName, cubeHue, newXPos, newYPos, newZPos));
 // }
  // End of main plotting definer.

  // Calls the grid functions to draw them. First the plane grids, then the axes
  // information on top of them.
 // drawXZGrid();
 // drawXYGrid();
 // drawYZGrid();
 // axes();
  
  // This section actually draws the cubes that were previously plotted, as well
  // as their labelings.
 // for (int i=0; i <=11; i++) {
  //  Cube c = cubes.get(i);


  //  c.makeCube();
  //  c.makeText();
 // }
    
    
    
//  }



  if (keyPressed) {
    if (key == 'i' || key == 'I') {
      currentScreen = infoB2;
    } else if (key == 'b' || key == 'B') {
      currentScreen = screen5;
    } else if (key == 'P' || key == 'p') {
      currentScreen = screen4;
    } else if (key == 'h' || key == 'H') {
      currentScreen = homepage;
    }
  }
}
void mousePressed() {
  switch(currentScreen.getEvent(mouseX, mouseY)) {
  case EVENT_BUTTON1:
    println("button 1!");
    currentScreen = BarScreen;
    break;
  case EVENT_BUTTON2:
    println("button 2!");
    break;
  case EVENT_BUTTON6:
    currentScreen = infoB2;
    break;
  case EVENT_BUTTON5:
    currentScreen = screen6;
    break;
  case EVENT_FORWARD:
    println("forward");
    currentScreen = infoB2;
    break;
  case EVENT_BACKWARD:
    println("backward");
    currentScreen = homepage;
    break;
  case EVENT_BUTTON7:
    println("Year Bar Chart");
    currentScreen = screen4;
    break;
  case EVENT_BUTTON8:
    currentScreen = screen5;
    break;
  case EVENT_BUTTON9:
    YearChartValues = matchingYearVal(allYears, china);
    break;
  case EVENT_BUTTON10:
    YearChartValues = matchingYearVal(allYears, UK);
    break;
  case EVENT_BUTTON11:
    YearChartValues = matchingYearVal(allYears, russiaSU);
    break;
  case EVENT_BUTTON12:
    YearChartValues = matchingYearVal(allYears, EU);
    break;
  case EVENT_BUTTON13:
    YearChartValues = matchingYearVal(allYears, other);
    break;
  case EVENT_BUTTON14:
    YearChartValues = matchingYearVal(allYears, US);
    break;
  }
}

void keyPressed() {
  if (actionMade != null) {
    actionMade.append(key);
  }
  if (actionMade5 != null) {
    actionMade5.append(key);
  } else if (actionMade6 != null) {
    actionMade6.append(key);
  } else if (actionMade7 != null) {
    actionMade7.append(key);
  }
}
