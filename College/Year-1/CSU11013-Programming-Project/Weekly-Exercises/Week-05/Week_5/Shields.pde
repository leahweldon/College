class Shield{
  
  float xpos; 
  float ypos;
  color shieldColor = color(255,0,0);
  boolean hit;
  
  Shield(float placeX, float placeY){
    xpos = placeX;
    ypos = placeY;
    hit = false;
  }
  
  //Draw a shield piece
  void draw(){
    if(hit == false){
      fill(shieldColor);
      stroke(255,0,0);
      rect(xpos-SHIELD_PIECE_WIDTH/2,ypos-SHIELD_PIECE_HEIGHT/2,SHIELD_PIECE_WIDTH,SHIELD_PIECE_HEIGHT);
    }
  }
  
  //See if a projectile has hit a shield piece, and remove it
  void explode(Bullet bullet){
    if(bullet.x <= xpos+SHIELD_PIECE_WIDTH && bullet.x >= xpos && bullet.y >= ypos && bullet.y <= ypos+SHIELD_PIECE_HEIGHT){
      hit = true;
      xpos = 0-50;
      ypos = 0-50;
      bullet.x = bulletGraveyard;
      bullet.y = bulletGraveyard;
    }
  } 
  
  void explode(Bomb bomb){
    if(bomb.xpos <= xpos+SHIELD_PIECE_WIDTH && bomb.xpos >= xpos && bomb.ypos >= ypos && bomb.ypos <= ypos+SHIELD_PIECE_HEIGHT){
      hit = true;
      xpos = 0-50;
      ypos = 0-50;
      bomb.xpos = bombGraveyard;
      bomb.ypos = bombGraveyard;
    } 
}
}
