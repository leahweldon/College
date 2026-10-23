Player player;
Bomb alienBomb[];
Alien alienArray[];
Bullet playerBullet[];
Shield shield1Array[][];
Shield shield2Array[][];
Shield shield3Array[][];
Shield shield4Array[][];
PImage myimage;
PImage myimage2;
int AlienRow = 1;
int AlienColumn = 10;
Alien[][] alien = new Alien[AlienColumn][AlienRow]; // 2D Alien array
ArrayList bullets = new ArrayList();

void setup()
{
  size(700, 600);  // screen size
  ellipseMode(RADIUS);
  myimage = loadImage("invader.gif");  // loading in first image
  myimage2 = loadImage("exploding.gif");  // loading in second image
  setAlien(myimage);
  shot = false;
  movingLeft1 = false;
  movingRight1 = false;
  keyBeingPressed = false;
  movingDownwards = false;
  projectileOnScreen = false;
  bottomHit = false;
  spacesMovedDown = 0;
  alienGraveyard = SCREENY + 100;
  bulletGraveyard = SCREENY + 1000;
  shieldGraveyard = SCREENY + 10000;
  alienArray  = new Alien[10];
  playerBullet = new Bullet[200];
  alienBomb  = new Bomb[200];
  bullets = new ArrayList();
  player = new Player(); // initalising player
  
   shield1ArrayInitialiser = new int[][] {
  { 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0 },
  { 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0 },
  { 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0 },
  { 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1 },
  { 1, 1, 1, 0, 0, 0, 00, 0, 0, 0, 1, 1, 1 }       };
  shield1Array = new Shield[13][5];
 shield2ArrayInitialiser = new int[][] {
  { 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0 },
  { 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0 },
  { 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0 },
  { 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1 },
  { 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1 }       };
  shield2Array = new Shield[13][5];
  shield3ArrayInitialiser = new int[][] {
  { 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0 },
  { 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0 },
  { 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0 },
  { 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1 },
  { 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1 }       };
  shield3Array = new Shield[13][5]; 
  shield4ArrayInitialiser = new int[][] {
  { 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0 },
  { 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0 },
  { 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0 },
  { 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1 },
  { 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1 }       }; 
  shield4Array = new Shield[13][5];
  
   for(int i=0;i<shield1ArrayInitialiser[1].length; i++){
    for(int j=0; j<shield1ArrayInitialiser.length; j++){
      shield1Array[i][j] = new Shield(999,999);
      shield2Array[i][j] = new Shield(999,999);
      shield3Array[i][j] = new Shield(999,999);
      shield4Array[i][j] = new Shield(999,999);}}
  for(int i=0; i<playerBullet.length; i++){
    Bullet b = (Bullet) bullets.get(i);}
  for(int i=0; i<alienBomb.length; i++){
    alienBomb[i] = new Bomb(-50,-50);}
  for(int i=0; i<alienArray.length; i++){
    alienArray[i] = new Alien(myimage, 30 * (2*(i+1)), 30 * (1*(1)));}
    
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
  
   if(projectileOnScreen == true){
          for(int k=0;k<alienBomb.length;k++){
            player.explode(alienBomb[k]);}}
            
 if(int(random(50))==1){
        projectileOnScreen=true;
        randomShootAlien = int(random(alienArray.length));
        alienBomb[currentAlienBombIndex] = new Bomb(alienArray[randomShootAlien].xpos, alienArray[randomShootAlien].ypos);
  
 if(projectileOnScreen == true){
        //take care of player's projectiles
        for(int k=0;k<playerBullet.length;k++){
          playerBullet[k].move();
          playerBullet[k].draw();
          playerBullet[k].collide();}
          
        //take care of invaders' projectiles
        for(int k=0;k<alienBomb.length;k++){
          alienBomb[k].drop();
          alienBomb[k].draw();
          alienBomb[k].collide();}}
            
            
        for(int i=0;i<shield1ArrayInitialiser[1].length; i++){
          for(int j=0;j<shield1ArrayInitialiser.length; j++){
            //Shield number 1
            if(shield1ArrayInitialiser[j][i]==1){
              shield1Array[i][j].draw();
              for(int k=0;k<alienBomb.length;k++){
                shield1Array[i][j].explode(alienBomb[k]);}
              for(int k=0;k<playerBullet.length;k++){
                shield1Array[i][j].explode(playerBullet[k]);}}
            if(shield1Array[i][j].hit==true){
              shield1ArrayInitialiser[j][i] = 0;}
            //Shield number 2
            if(shield2ArrayInitialiser[j][i]==1){
              shield2Array[i][j].draw();
              for(int k=0;k<alienBomb.length;k++){
                shield2Array[i][j].explode(alienBomb[k]);}
              for(int k=0;k<playerBullet.length;k++){
                shield2Array[i][j].explode(playerBullet[k]);}}
            if(shield2Array[i][j].hit==true){
              shield2ArrayInitialiser[j][i] = 0;}
            //Shield number 3
            if(shield3ArrayInitialiser[j][i]==1){
              shield3Array[i][j].draw();
              for(int k=0;k<alienBomb.length;k++){
                shield3Array[i][j].explode(alienBomb[k]);}
              for(int k=0;k<playerBullet.length;k++){
                shield3Array[i][j].explode(playerBullet[k]);}}
            if(shield3Array[i][j].hit==true){
              shield3ArrayInitialiser[j][i] = 0;}
            //Shield number 4
            if(shield4ArrayInitialiser[j][i]==1){
              shield4Array[i][j].draw();
              for(int k=0;k<alienBomb.length;k++){
                shield4Array[i][j].explode(alienBomb[k]);}
              for(int k=0;k<playerBullet.length;k++){
                shield4Array[i][j].explode(playerBullet[k]);}}
            if(shield4Array[i][j].hit==true){
              shield4ArrayInitialiser[j][i] = 0;}}}
              
                //move all the space-invader_1s
      for(int i=0; i<alienArray.length; i++){
        alienArray[i].move();
        alienArray[i].draw();
        alienArray[i].disappear();
        if(projectileOnScreen == true){
          for(int k=0;k<playerBullet.length;k++){
            alienArray[i].explode(playerBullet[k]);}}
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

class Alien
{
  float xpos;                      // setting variables
  float ypos;
  float ximg = 0;
  float speed = 2;
  PImage myimage;
  PImage myimage2;
  Boolean moveLeft = false;    // movement boolean
  float lastPosition;
  int bounce;
  int timeOfExplosion;
  boolean killed;
  boolean exploded;
  int SPACES_TO_BE_MOVED_DOWN;
  int spacesMovedDown;
  float dx;
  float dy;

  Alien(PImage myimage, float x, float y)
  {
    this.myimage =myimage;
    this.xpos = x;
    this.ypos = y;
    bounce = 2;
    timeOfExplosion =-1;
    exploded = false;
    myimage = loadImage("invader.gif");  // loading in first image
    myimage2 = loadImage("exploding.gif"); 
    SPACES_TO_BE_MOVED_DOWN = myimage.height/2;
    spacesMovedDown = 0;
    dx = 2;
    dy = 2;
    timeOfExplosion =-1;
    exploded = false;
  }

  void display()
  {
    image(myimage, xpos, ypos, 40, 40);    // display alien image as start image
  }

  void move(){
    if(exploded == false){
      if(xpos-myimage.width/2-3 <= 0){
        movingDownwards = true;}
        
      if(spacesMovedDown >= SPACES_TO_BE_MOVED_DOWN){
        movingDownwards = false;
        spacesMovedDown = 0;
        dx = -dx;
        xpos += dx;}
      
      if(movingDownwards == true){
        spacesMovedDown++;
        ypos += dy;
        if(frameCount%10==0){
          ypos += bounce;
          bounce = - bounce;}
      }
    
      else{
        xpos += dx;
        if(frameCount%10==0){
          ypos += bounce;
          bounce = - bounce;}
      }
      
      if(xpos+myimage.width/2+3 >= SCREENX){
        movingDownwards = true;}
        
      if(ypos+myimage.height/2>=SCREENY-2*MARGIN){
        bottomHit = true;}
    } 
  }
  
 void draw() {
    if(killed==false){
     if(timeOfExplosion < 0){
       fill(0);
       noStroke();
     }
    }
 }

  //Test to see if a projectile kills the invader. If so, make him explode.
  void explode(Bullet bullet){
    if(bullet.x <= xpos+myimage.width/2 && bullet.x >= xpos-myimage.width/2 && bullet.y >= ypos-myimage.height/2 && bullet.y <= ypos+myimage.height/2){
      exploded = true;
      myimage = myimage2;
      timeOfExplosion = frameCount;
    }
  }
   void disappear(){
  if(frameCount - timeOfExplosion == EXPLOSION_TIME && frameCount > EXPLOSION_TIME){
      killed = true;
      xpos = alienGraveyard;
      ypos = alienGraveyard;}}

}  

void movePlayer() {
     player.xpos = mouseX; // player moves with mouse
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
    b.draw();
  }
}
