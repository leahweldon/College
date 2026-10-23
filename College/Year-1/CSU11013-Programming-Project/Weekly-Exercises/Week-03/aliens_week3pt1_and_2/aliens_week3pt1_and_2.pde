PImage myimage;
int AlienRow = 1;
int AlienColumn = 1;
Alien[][] alien = new Alien[AlienColumn][AlienRow];

void setup()
{
  size(700, 600);
  myimage = loadImage("invader.gif");
  setAlien();
  frameRate(50);
}

void draw()
{
  image(myimage, 0, 100);
  background(255);
  for (int i = 0; i < AlienColumn; i++) 
  {
    for (int j = 0; j < AlienRow; j++) 
    {
      alien[i][j].update();
    }
  }
}

void setAlien()
{
  for (int i = 0; i < AlienColumn; i++) 
  {
    for (int j = 0; j < AlienRow; j++) 
    {
      alien[i][j] = new Alien(30 * (2*(i+1)), 30 * (1*(j+1)));
    }
  }
}

class Alien
{
  float x;
  float y;
  float ximg = 0;
  float speed = 2;
  int direction = 1;
  int myimageHeight;
  int count = 0;

  Boolean moveLeft = false;

  Alien(float x, float y)
  {
    this.x = x;
    this.y = y;
    myimageHeight = myimage.height;
  }

  void display()
  {
    
    image(myimage, x, y, 40, 40);
  }

  void move() 
 {

    if (x< 0 || (x+myimage.width >= width))
    {
      if (count< myimageHeight) // ensuring invader does not move down past its own height
      {

        y++;
        count++;
      } else
      {
        x+= direction;
        count = 0;
      }
    } else
    {
      x+= direction;
    }
  }

  void update() 
  {
    display();
    move();
  }
}
