class Player {
  float x, y;

  Player() {
    this.x = width/2;
    this.y = height-50;
  }

  void display() {
    fill(0);
    rect(this.x, this.y, 30, 10);   
  }

  void shoot() {
      Bullet bullet = new Bullet(this.x+12.5, this.y, -5);
      bullets.add(bullet);
  }
}
