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
  
    void collide(Alien [][] alien){
  for(int i = 0; i<AlienColumn; i++){
    for( int j = 0; j<AlienRow; j++){
    if (x > alien[i][j].x
    && x < alien[i][j].x + alien[i][j].x
    && y > alien[i][j].y
    && y < alien[i][j].y +alien[i][j].y){
      alien[i][j].explode();
      return;
    }
   }
  }
}
  
  
  
}
