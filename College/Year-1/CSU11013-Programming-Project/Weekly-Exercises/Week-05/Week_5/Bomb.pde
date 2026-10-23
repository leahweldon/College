class Bomb {
  float xpos; 
  float ypos;
  color bombColor = color(255,0,0);
  int dy;
  
  Bomb(float shootingPositionX,float shootingPositionY){
    xpos = shootingPositionX;
    ypos = shootingPositionY;
   
    dy = 1;
  }
  
  //Move a projectile upwards
  void move(){
    if(projectileOnScreen){
    ypos-= 10;}
  }
  
  //Move a projectile downwards
  void drop(){
    if(projectileOnScreen){
    ypos+= 10*dy;}
  }
  
  //Draw a projectile
  void draw(){
    if(projectileOnScreen){
      fill(bombColor);
      noStroke();
      rect(xpos-BOMB_WIDTH/2,ypos-BOMB_HEIGHT/2,BOMB_WIDTH,BOMB_HEIGHT);
    }
  }
  
  //Delete a projectile if it has travelled off the screen
  void collide(){
    if(ypos <= 0 || ypos >= SCREENY){
    ypos = bombGraveyard;}
  }
}
