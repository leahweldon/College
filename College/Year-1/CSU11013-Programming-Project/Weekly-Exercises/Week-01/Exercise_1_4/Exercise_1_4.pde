int i;
int j = -199;
int k = 199;
int l = 399;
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
  
  rect( k, 90, 50, 50);
  if (k--<=-50) k = 349;
  rect( l, 90, 50, 50);
  if (l--<=-50) l = 349;
 frameRate (20);

}
