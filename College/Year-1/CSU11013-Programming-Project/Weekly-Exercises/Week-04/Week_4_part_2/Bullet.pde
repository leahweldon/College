class Bullet {
  float x;
  float y;         // variables set
  float velocity;

  Bullet(float x, float y, float velocity) {
    this.x = x;
    this.y = y;
    this.velocity = velocity;
  }

  void display(){
    fill(0);                      // creating bullet
    rect(this.x, this.y, 5,15);
  }

  void move(){
    this.y+=this.velocity;                  // moving and distroying bullets
    if (this.y > height || this.y < 0){
      bullets.remove(this);
    }
  }
}
