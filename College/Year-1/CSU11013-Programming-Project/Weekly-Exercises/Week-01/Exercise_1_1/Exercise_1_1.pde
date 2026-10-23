int i;
int j;
int k = 200;
void setup(){
  size (200, 200);
  frameRate(50);
}
void draw(){
  background(88, 24, 69);
  rect (i, 50, 50, 50);
  noStroke(); fill (218, 247, 166);
  if (i++>=199) i = 0;
  rect (90, j, 50, 50);
  noStroke(); fill (255, 195, 0);
  if (j++>=199) j = 0;
  rect (k--, 30, 50, 50);
  noStroke(); fill (255, 87, 51);
  if (k--<=0) k = 200;
  frameRate(20);
  
  
}
