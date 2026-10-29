class Alien {
  float xpos;
  float ypos;
  float speed; 
  float lastPosition;
  PImage myimage;
  PImage myimage2;
  int bounce;
  int timeOfExplosion;
  boolean killed;
  int SPACES_TO_BE_MOVED_DOWN;
  int spacesMovedDown;
  float dx;
  float dy;
  boolean exploded;
  
  Alien(float startingPosX, float startingPosY){
    xpos = startingPosX;
    ypos = startingPosY;
    myimage= loadImage("invader.gif");
    myimage2= loadImage("exploding.gif");
    bounce = 2;
    SPACES_TO_BE_MOVED_DOWN = myimage.height/2;
    spacesMovedDown = 0;
    dx = 2;
    dy = 2;
    timeOfExplosion =-1;
    exploded = false;
  }
  
  //Move the space invader
  void move(){
    if(exploded == false){
      if(xpos-myimage.width/2-SCREEN_BORDER <= 0){
        movingDownwards = true;}
        
      if(spacesMovedDown >= SPACES_TO_BE_MOVED_DOWN){
        movingDownwards = false;
        spacesMovedDown = 0;
        dx = -dx;
        xpos += dx;}
      
      if(movingDownwards == true){
        spacesMovedDown++;
        ypos += dy;
        if(frameCount%10==0){
          ypos += bounce;
          bounce = - bounce;}
      }
    
      else{
        xpos += dx;
        if(frameCount%10==0){
          ypos += bounce;
          bounce = - bounce;}
      }
      
      if(xpos+myimage.width/2+SCREEN_BORDER >= SCREENX){
        movingDownwards = true;}
        
      if(ypos+myimage.height/2>=SCREENY-2*MARGIN){
        gameSetup = true;
        bottomHit = true;}
    } 
  }
     
  //Draw invader with his specific invader_1 configuration
  void draw() {
    if(killed==false){
        image(myimage, xpos-myimage.width/2, ypos-myimage.height/2);
    }
    
  }
  
  //Test to see if a projectile kills the invader. If so, make him explode.
  void explode(Projectile projectile){
    if(projectile.xpos <= xpos+myimage.width/2 && projectile.xpos >= xpos-myimage.width/2 && projectile.ypos >= ypos-myimage.height/2 && projectile.ypos <= ypos+myimage.height/2){
      exploded = true;
      myimage = myimage2;
      timeOfExplosion = frameCount;
    }
  }
  
  //Get rid of an invader who has just exploded
  void disappear(){
  if(frameCount - timeOfExplosion == EXPLOSION_TIME && frameCount > EXPLOSION_TIME){
      killed = true;
      xpos = alienGraveyard;
      ypos = alienGraveyard;}}

}
