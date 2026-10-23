class Alien
{
  float x;                      // setting variables
  float y;
  float ximg = 0;
  float speed = 2;
  PImage myimage;
  Boolean moveLeft = false;   // movement boolean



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
  void explode() {
    myimage = myimage2;
    deadAlien = true;// changing alien image to exploding image
  }
  void update()
  {
    display();
    move();
  }
  void getBomb() {
    Bomb aBomb = getBomb();
    if (aBomb!= null) {
      if (aBomb.collide(player)){ 
      }
      }
    }
  }
