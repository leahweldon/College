class Player {
  float xpos, ypos;

  Player() {
    this.xpos = width/2;
    this.ypos = height-50;
  }

  void display() {
    fill(0);
    rect(this.xpos, this.ypos, 30, 10);   
  }

  void shoot() {
      Bullet bullet = new Bullet(this.xpos+12.5, this.ypos, -5);
      bullets.add(bullet);
  }
  
  void explode(Bomb alienBomb){
    if(alienBomb.xpos <= xpos+paddle_width/2 && alienBomb.xpos >= xpos-paddle_width/2 && alienBomb.ypos>= ypos-paddle_height && alienBomb.ypos <= ypos+paddle_height){
    bottomHit = true;
   }
  }
}
