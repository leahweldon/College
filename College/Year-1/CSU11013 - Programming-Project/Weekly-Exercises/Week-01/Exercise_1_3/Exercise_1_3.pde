int i;
int j = -199;
void setup(){
  size(200, 200);
  noStroke(); fill (255, 195, 0);
  smooth();
}
void draw(){
  background (255, 87, 51);
  rect (i, 20, 50, 50);
  if (i++>=199) i = 0 ;
  rect (j, 20, 50, 50);
  if (j++>=0) j = -199;
  
}
  
