Player player;
Bomb bomb;
PImage myimage;
PImage myimage2;
int AlienRow = 1;
int AlienColumn = 10;
Alien[][] alien = new Alien[AlienColumn][AlienRow]; // 2D Alien array
ArrayList bullets = new ArrayList();
ArrayList bombs = new ArrayList();
Boolean deadAlien = false;
PFont myFont;

void setup()
{
  size(700, 600);  // screen size
  myimage = loadImage("invader.gif");  // loading n first image
  myimage2 = loadImage("exploding.gif");  // loading in second image
  setAlien(myimage);
  bullets = new ArrayList();
  player = new Player(); // initalising player
  randomSeed(0);  // Selecting random number (Changes each time)
  bombGraveyard = SCREENY + 1000;
  gameOn = true;
  bomb = new Bomb(50, 50);
  myFont = loadFont("AppleGothic-30.vlw");
  textFont(myFont);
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
  bomb.draw();
  bomb.fire();


  if (bomb.collide(player) == true) {
    fill(255, 34, 45);
    text("Game Over", 250, 250);
  }


  for (int i=0; i < bombs.size(); i++) {

    Bomb b = (Bomb) bombs.get(i);
    if (b.generated == true) {
      b.draw();
      b.fire();
      b.intersect(player);
      if (b.finished()) {
        bombs.remove(b);
      }
    }
  }

  //for (int i=0; i< AlienColumn; i++) {
  //  for (int j=0; j<AlienRow; j++) {
  //    int column_select=int(random(10));
  //    int row_select=0;
  //    if (deadAlien == false) {
  //      bombs.add(new Bomb(50));
  //    }
  //  }
  //}

  for (int i=0; i < bombs.size(); i++) {

    Bomb b = (Bomb) bombs.get(i);
    b.draw();
    b.fire();
  }

  for (int i = 0; i < AlienColumn; i++) // Nested for loops for 2D Array
  {                                     // to access both the i column and the j row
    for (int j = 0; j < AlienRow; j++)
    {
      alien[i][j].update();
      bomb = alien[i][j].getBomb();
      if (bomb != null)
      {
        bomb.draw();
        bomb.offscreen();
        bomb.fire();
        bomb.collide(player);
      }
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
    b.collide(alien);
  }
}
