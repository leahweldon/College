class Bullet {
  float x;
  float y;         // variables set
  float velocity;

  Bullet(float x, float y, float velocity) {
    this.x = x;
    this.y = y;
    this.velocity = velocity;
  }

 void draw(){
    if(projectileOnScreen){
      fill(0);
      noStroke();
      rect(this.x, this.y, 5,15);
    }
  }
  
  void move(){
    this.y+=this.velocity;                  // moving and distroying bullets
    if (this.y > height || this.y < 0){
      bullets.remove(this);
    }
  }
    void collide(){
    if(y <= 0 || y >= SCREENY){
    y = bombGraveyard;}
  }
}
  
