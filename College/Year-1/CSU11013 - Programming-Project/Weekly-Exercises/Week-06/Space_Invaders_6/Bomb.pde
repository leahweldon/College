class Bomb {
  int x;
  int y;
  int b;
  float xpos;
  float ypos;
  float velocity;
  float yspeed;
  boolean generated;
  boolean hit = false;

  Bomb(int xpos, int ypos) {
    x = xpos;
    y = ypos;
    //  this.velocity = velocity;
  }

  void draw() {
    fill(235, 25, 12);
    rect(x, y, 10, 10);
  }

  void fire() {
    y++;
    // this.y+=this.velocity;
  }

  boolean finished() {

    if (ypos-yspeed < 50 || ypos-yspeed > 950) return true;
    else return false;
  }

  boolean intersect(Player player) {
    float distance = dist(xpos, ypos, player.x, player.y);
    if (distance < 25) {
      return true;
    } else {
      return false;
    }
  }
  boolean offscreen() {
    if (y > 599)
      return true;
    else return false;
  }

  boolean collide(Player aplayer) {
    if ( x  + BOMB_WIDTH >= aplayer.x && x <= aplayer.x+paddle_width && y <= aplayer.y+paddle_height && y+BOMB_HEIGHT >= aplayer.y) {
      return true;
    } else {
      return false;
    }
  }
}
