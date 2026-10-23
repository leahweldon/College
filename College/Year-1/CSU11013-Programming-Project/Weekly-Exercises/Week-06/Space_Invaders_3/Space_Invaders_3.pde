
final int PLAYER_WIDTH        = 30;
final int PLAYER_HEIGHT       = 15;
final int FRAMES_PER_SECOND     = 30;
final int MARGIN                = 30;
final int PROJECTILE_WIDTH      = 4;
final int PROJECTILE_HEIGHT     = 8;
final int SHIELD_PIECE_WIDTH    = 4;
final int SHIELD_PIECE_HEIGHT   = 8;
final int POWER_UP_HEIGHT       = 30;
final int POWER_UP_WIDTH        = 30;
final int SCREENX               = 500;
final int SCREENY               = 600;
final int SCREEN_BORDER         = 3;
final int EXPLOSION_TIME        = 8;
final int AMOUNT_OF_INVADERS    = 10;
final float SPACE_WHILE_DANCING = 2.4;
final float AMOUNT_BETWEEN_INVADERS = 1.5;
final float BULLET_DELAY        = 4;
final float SPEED               = 2;        // <-- Change this number to instantly alter the difficulty

Boolean movingDownwards;
Boolean movedOut;
boolean projectileOnScreen;
boolean onMenuScreen;
boolean gameSetup;
boolean bottomHit;
boolean powerUpOnScreen;
boolean newHighScore;
boolean onHighScoresMenu;
boolean shot;
boolean movingLeft1;
boolean movingRight1;
boolean keyBeingPressed;
boolean paused;  
boolean selection1;
boolean selection2;
boolean selection3;
boolean initialsEntered;
boolean onHowToPlayScreen;
float   stash;
float   currentPowerUp;
float   bulletCooldown;
int     currentSelection;
int     score;
int     livesRemaining;
int     killCount;
int     powerUpTime;
int     currentPlayerProjectileIndex;
int     currentInvaderProjectileIndex;
int     fireRate;
int     randomInvaderForPowerUp;
int     randomShootInvader;
int     lastScore;
int     spacesMovedDown;
int     alienGraveyard;
int     bulletGraveyard;
int     shieldGraveyard;
int     powerUpGraveyard;
int[]   topHighScores;
int[][] shieldPiece1ArrayInitialiser;
int[][] shieldPiece2ArrayInitialiser;
int[][] shieldPiece3ArrayInitialiser;
int[][] shieldPiece4ArrayInitialiser;
PFont   gameFont;
PFont   scoreFont;
String[] highScoresStrings;
String[] scoreHolders;
String   typing;
String   saved;
PImage myimage;
PImage myimage2;

Player          thePlayer;
Alien           alienArray[];
Projectile      playerProjectile[];
Projectile      invaderProjectile[];
ShieldPiece     shieldPiece1Array[][];
ShieldPiece     shieldPiece2Array[][];
ShieldPiece     shieldPiece3Array[][];
ShieldPiece     shieldPiece4Array[][];

void setup(){
  size(SCREENX,SCREENY);
  ellipseMode(RADIUS);
  frameRate(FRAMES_PER_SECOND);
  background(0);
  
  movingDownwards    = false;
  onMenuScreen       = true;
  gameSetup          = false;
  projectileOnScreen = false;
  bottomHit          = false;
  paused             = false;
  newHighScore       = false;
  onHighScoresMenu   = false;
  powerUpOnScreen    = false;
  shot               = false;
  movingLeft1        = false;
  movingRight1       = false;
  keyBeingPressed    = false;
  paused             = false;
  onHowToPlayScreen  = false;
  currentSelection   = 100000001;
  score              = 0;
  spacesMovedDown    = 0;
  livesRemaining     = 3;
  killCount          = 0;
  stash              = 0;
  currentPowerUp     = 0;
  bulletCooldown     = 0;
  fireRate           = 2;
  powerUpTime        = 30;
  currentPlayerProjectileIndex  = 0;
  currentInvaderProjectileIndex = 0;
  alienGraveyard   = SCREENY + 100;
  bulletGraveyard    = SCREENY + 1000;
  shieldGraveyard    = SCREENY + 10000;
  powerUpGraveyard   = SCREENY + 100000;
  lastScore          = 0;
  thePlayer          = new Player();
  alienArray     = new Alien[AMOUNT_OF_INVADERS];
  playerProjectile   = new Projectile[200];
  invaderProjectile  = new Projectile[200];
  
  //Here shield piece Arrays can be drawn out in 1s and 0s, which will be reflected in the way they are arranged in the game.
  //  Each 1 in a 2D array will materialise as part of one of a player's shields during the game.
  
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
  for(int i=0; i<playerProjectile.length; i++){
    playerProjectile[i]     = new Projectile(-50,-50);}
  for(int i=0; i<invaderProjectile.length; i++){
    invaderProjectile[i]     = new Projectile(-50,-50);}
  for(int i=0; i<alienArray.length; i++){
    alienArray[i] = new Alien(60,i*myimage.height*SPACE_WHILE_DANCING+myimage.height);}

  // Initialise different fonts
  gameFont           = loadFont("DINCondensed-Bold-48.vlw");
  scoreFont          = loadFont("HiraKakuStdN-W8-48.vlw");
}


void draw()
{
      background(255);
      //if projectile is on screen
      if(projectileOnScreen == true){
          for(int k=0;k<invaderProjectile.length;k++){
            thePlayer.explode(invaderProjectile[k]);}}
    
       //randomly let invaders shoot projectiles
      if(int(random(20*2+10))==1){
        projectileOnScreen=true;
        randomShootInvader = int(random(alienArray.length));
        invaderProjectile[currentInvaderProjectileIndex] = new Projectile(alienArray[randomShootInvader].xpos, alienArray[randomShootInvader].ypos);
       
      //if projectiles are on the screen
      if(projectileOnScreen == true){
        //take care of player's projectiles
        for(int k=0;k<playerProjectile.length;k++){
          playerProjectile[k].move();
          playerProjectile[k].draw();
          playerProjectile[k].collide();}
        //take care of invaders' projectiles
        for(int k=0;k<invaderProjectile.length;k++){
          invaderProjectile[k].drop();
          invaderProjectile[k].draw();
          invaderProjectile[k].collide();}}
      //take care of all the shields' shield pieces
      for(int i=0;i<shieldPiece1ArrayInitialiser[1].length; i++){
          for(int j=0;j<shieldPiece1ArrayInitialiser.length; j++){
            //Shield number 1
            if(shieldPiece1ArrayInitialiser[j][i]==1){
              shieldPiece1Array[i][j].draw();
              for(int k=0;k<invaderProjectile.length;k++){
                shieldPiece1Array[i][j].explode(invaderProjectile[k]);}
              for(int k=0;k<playerProjectile.length;k++){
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
      //move all the space-invader_1s
      for(int i=0; i<alienArray.length; i++){
        alienArray[i].move();
        alienArray[i].draw();
        alienArray[i].disappear();
        if(projectileOnScreen == true){
          for(int k=0;k<playerProjectile.length;k++){
            alienArray[i].explode(playerProjectile[k]);}}
      }
    
      }
      //Take care of general drawing
      thePlayer.move();
      thePlayer.draw();
      //count down the power-up time
      if(frameCount%FRAMES_PER_SECOND==0 && currentPowerUp !=0){
        powerUpTime--;}
      //take care of bullet-cooldown time
      if((frameCount%FRAMES_PER_SECOND==0||frameCount%FRAMES_PER_SECOND==FRAMES_PER_SECOND/2) && bulletCooldown >0 && fireRate==4){
        bulletCooldown-=fireRate;}
      else if((frameCount%FRAMES_PER_SECOND==0||frameCount%FRAMES_PER_SECOND==FRAMES_PER_SECOND/2) && bulletCooldown >0 && fireRate==2){
        bulletCooldown-=fireRate;}
      if(bulletCooldown<0){bulletCooldown=0;}
  }
