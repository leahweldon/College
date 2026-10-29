class Ball {
  float x;
  float y;
  float dx;
  float dy;
  float ball_vert_speed = 1;
  float ball_hori_speed = 2;
  int radius;
  color ballColor = color(255, 87, 51);
  
  Ball(){
    x = random(SCREENX/4, SCREENX/2);
    y = random(SCREENY/4, SCREENY/2);
    dx = random(1, 2);
    dy = random(1, 2);
    radius=10;
    
if(x > height-radius) {
ball_vert_speed = ball_vert_speed * -1;
}

if(y < 15+27) {
ball_vert_speed = ball_vert_speed * -1;
}
  }
  void update(){
    x = x+dx;
    y = y+dy;
  }
  void draw(){
    fill(ballColor);
    ellipse(int(x), int(y), radius, radius); //<>//
  }
  void collide(Player myplayer){
    if(y >= myplayer.y())
      dy=-dy;
    if(x+radius>=SCREENX || x<=radius){
      dx=-dx;
    }
  }
   void collide(Computer mycomputer){
    if(y >= mycomputer.y())
      dy=-dy;
    if(x+radius>=SCREENX || x<=radius){
      dx=-dx;
    }
  }
}
