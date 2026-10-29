Player player;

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
  
  for (int i = 0; i < AlienColumn; i++) // Nested for loops for 2D Array 
  {                                     // to access both the i column and the j row
    for (int j = 0; j < AlienRow; j++) 
    {
      alien[i][j].update();
      float x = random(1);      //random number between 0 and 1
      if(x < 0.001){            // if random number is less than 0.001
        alien[i][j].explode();  // Alien image changes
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

class Alien
{
  float x;                      // setting variables
  float y;
  float ximg = 0;
  float speed = 2;
  PImage myimage;
  Boolean moveLeft = false;    // movement boolean

  Alien(PImage myimage, float x, float y)
  {
    this.myimage =myimage;
    this.x = x;
    this.y = y;
   
  }

  void display()
  {
    image(myimage, x, y, 40, 40);    // display alien image as start image
  }

  void move()                         
  { 
    if (!moveLeft)                    // alien moves right
    {
      x += speed;
    }
    if (moveLeft)                    // alien moves left
    {
      x -= speed;
    }
    if (x <= 0)                      // alien moves down left side
    {
      moveLeft = false;
      y += 35;
    }
    if (x >= 699 - myimage.width)    // alien moves down right side
    {
      moveLeft = true;
      y += 35;
    }
    
  }
void explode(){
  myimage = myimage2;  // changing alien image to exploding image
}
  void update() 
  {
    display();
    move();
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
