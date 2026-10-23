class Ball {
  float x;
  float y;
  float dx;
  float dy;
  int radius;
  color ballColor = color(200, 100, 50);
  
  Ball(){
   reset();
  }
  
  void reset(){
    x = random(SCREENX/4, SCREENX/2);
    y = random(SCREENY/4, SCREENY/2);
    dx = random(1, 2);
    dy = random(1, 2);
    radius=5;
  }
  void update(){
    x = x+dx;
    y = y+dy;
  }
  void draw(){
    fill(ballColor);
    ellipse(int(x), int(y), radius, radius);
  }
  void collide(Player myplayer){
    if(y >= myplayer.y())
      dy=-dy;
    if(x+radius>=SCREENX || x<=radius){
      dx=-dx;
    } 
}
