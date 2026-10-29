Player player;
ShieldPiece     shieldPiece1Array[][];
ShieldPiece     shieldPiece2Array[][];
ShieldPiece     shieldPiece3Array[][];
ShieldPiece     shieldPiece4Array[][];
PImage myimage;
PImage myimage2;
int AlienRow = 1;
int AlienColumn = 10;
Alien[][] alien = new Alien[AlienColumn][AlienRow]; // 2D Alien array
ArrayList bullets = new ArrayList();

void setup()
{
  size(700, 600);  // screen size
  myimage = loadImage("invader.gif");  // loading in first image
  myimage2 = loadImage("exploding.gif");  // loading in second image
  setAlien(myimage);
  bullets = new ArrayList();
  player = new Player(); // initalising player
  randomSeed(0);  // Selecting random number (Changes each time)
  alienGraveyard = SCREENY + 100;
  
    shieldPiece1ArrayInitialiser = new int[][] {
  { 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0 },
  { 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0 },
  { 0, 1, 1, 1, 0, 0, 0, 0, 0, 1, 1, 1, 0 },
  { 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1 },
  { 1, 1, 1, 0, 0, 0, 00, 0, 0, 0, 1, 1, 1 }       };
  shieldPiece1Array = new ShieldPiece[13][5];
  shieldPiece2ArrayInitialiser = new int[][] {
  { 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0 },
  { 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0 },
  { 0, 1, 1, 1, 0, 0, 0, 0, 0, 1, 1, 1, 0 },
  { 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1 },
  { 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1 }       };
  shieldPiece2Array = new ShieldPiece[13][5];
  shieldPiece3ArrayInitialiser = new int[][] {
  { 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0 },
  { 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0 },
  { 0, 1, 1, 1, 0, 0, 0, 0, 0, 1, 1, 1, 0 },
  { 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1 },
  { 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1 }       };
  shieldPiece3Array = new ShieldPiece[13][5]; 
  shieldPiece4ArrayInitialiser = new int[][] {
  { 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0 },
  { 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0 },
  { 0, 1, 1, 1, 0, 0, 0, 0, 0, 1, 1, 1, 0 },
  { 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1 },
  { 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1 }       }; 
  shieldPiece4Array = new ShieldPiece[13][5];
  
  for(int i=0;i<shieldPiece1ArrayInitialiser[1].length; i++){
    for(int j=0; j<shieldPiece1ArrayInitialiser.length; j++){
      shieldPiece1Array[i][j]     = new ShieldPiece(999,999);
      shieldPiece2Array[i][j]     = new ShieldPiece(999,999);
      shieldPiece3Array[i][j]     = new ShieldPiece(999,999);
      shieldPiece4Array[i][j]     = new ShieldPiece(999,999);}} 
  
  
  
  
  
  
}

void draw()
{
  image(myimage, 0, 100);
  image(myimage2, 0, 100);
  background(255);
  rectMode(RADIUS);
  ellipseMode(RADIUS);
  player.display();
  movePlayer();
  handleBullets();
  
        for(int i=0;i<shieldPiece1ArrayInitialiser[1].length; i++){
          for(int j=0;j<shieldPiece1ArrayInitialiser.length; j++){
            //Shield number 1
            if(shieldPiece1ArrayInitialiser[j][i]==1){
              shieldPiece1Array[i][j].draw();
              for(int k=0;k<invaderProjectile.length;k++){
                shieldPiece1Array[i][j].explode(invaderProjectile[k]);}
              for(int k=0;k<.length;k++){
                shieldPiece1Array[i][j].explode(playerProjectile[k]);}}
            if(shieldPiece1Array[i][j].hit==true){
              shieldPiece1ArrayInitialiser[j][i] = 0;}
            //Shield number 2
            if(shieldPiece2ArrayInitialiser[j][i]==1){
              shieldPiece2Array[i][j].draw();
              for(int k=0;k<invaderProjectile.length;k++){
                shieldPiece2Array[i][j].explode(invaderProjectile[k]);}
              for(int k=0;k<playerProjectile.length;k++){
                shieldPiece2Array[i][j].explode(playerProjectile[k]);}}
            if(shieldPiece2Array[i][j].hit==true){
              shieldPiece2ArrayInitialiser[j][i] = 0;}
            //Shield number 3
            if(shieldPiece3ArrayInitialiser[j][i]==1){
              shieldPiece3Array[i][j].draw();
              for(int k=0;k<invaderProjectile.length;k++){
                shieldPiece3Array[i][j].explode(invaderProjectile[k]);}
              for(int k=0;k<playerProjectile.length;k++){
                shieldPiece3Array[i][j].explode(playerProjectile[k]);}}
            if(shieldPiece3Array[i][j].hit==true){
              shieldPiece3ArrayInitialiser[j][i] = 0;}
            //Shield number 4
            if(shieldPiece4ArrayInitialiser[j][i]==1){
              shieldPiece4Array[i][j].draw();
              for(int k=0;k<invaderProjectile.length;k++){
                shieldPiece4Array[i][j].explode(invaderProjectile[k]);}
              for(int k=0;k<playerProjectile.length;k++){
                shieldPiece4Array[i][j].explode(playerProjectile[k]);}}
            if(shieldPiece4Array[i][j].hit==true){
              shieldPiece4ArrayInitialiser[j][i] = 0;}}}
  
  
  
  
  
  
  
  
  for (int i = 0; i < AlienColumn; i++) // Nested for loops for 2D Array 
  {                                     // to access both the i column and the j row
    for (int j = 0; j < AlienRow; j++) 
    {
      alien[i][j].update();
    }
  }
}

void setAlien(PImage myimage)
{
  for (int i = 0; i < AlienColumn; i++)  // nested for loop 
  {
    for (int j = 0; j < AlienRow; j++) 
    {
      alien[i][j] = new Alien(myimage, 30 * (2*(i+1)), 30 * (1*(j+1)));  // setting up aliens
    }
  }
}


void movePlayer() {
     player.x = mouseX; // player moves with mouse
}

void mousePressed() {
      if (mousePressed) {        // if mouse pressed then player shoots
        player.shoot();
       }
      }
void handleBullets() {
  for (int i = 0; i < bullets.size(); i++) {  // displaying bullets
    Bullet b = (Bullet) bullets.get(i);
    b.move();
    b.display();
  }
}
