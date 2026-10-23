final int ALIEN_DEAD = 20;
final int FORWARD = 0;
final int BACKWARD = 1;

class Alien {
  int x, y, direction;
  int status;
  PImage normalImg, explodeImg;
  
  
Alien (int xpos, int ypos, PImage okImg, PImage exImg){ 
  x = xpos;
  y = ypos;
  status = ALIEN_ALIVE;
  normalImg=okImg; explodeImg=exImg; direction=FORWARD;
  }

   void move(){
    if(direction==FORWARD){
      if(x+normalImg.width<SCREENX-MARGIN-1)
        x++;
    else{
      direction = BACKWARD; 
      y+=normalImg.height+GAP;
    } 
  }
  else if(x>MARGIN+1) x--;
  else {
     direction = FORWARD;
      y+=normalImg.height+GAP; }
   }


  void draw(){ 
    if(status==ALIEN_ALIVE)
      image(normalImg, x, y);
    else if(status!=ALIEN_DEAD){
      image(explodeImg, x, y);
      status++;
    }
  }
  
  void die(){
    if(status==ALIEN_ALIVE)
      status = ALIEN_EXPLODING;
    }
}
    
