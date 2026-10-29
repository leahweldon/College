// This class defines the bounding box in order to draw the various axes and labels that would be used in the plot 
// Created by L.W
void axes() {  
  stroke(100, 100, 100);
  fill(100, 0, 100);
  textMode(MODEL); // This allows us to manipulate the text as a 3D object.
  textSize(20);
  
  textAlign(CENTER, CENTER); //Aligns in exact center of text for better
                             //aligning with axes.
  
  //Draws one set of axes labels                           
  text("1000", 60, -10, 0);
  text("2000", 120, -10, 0);
  text("3000", 180, -10, 0);
  text("4000", 240, -10, 0);
  text("5000", 300, -10, 0);
  text("6000", 360, -10, 0);
  
  //Draws another set of axes labels
  text("1000", -10, 60, 0);
  text("2000", -10, 120, 0);
  text("3000", -10, 180, 0);
  text("4000", -10, 240, 0);
  text("5000", -10, 300, 0);
  text("6000", -10, 360, 0);
  
  //Draws final set of axes labels
  text("1000", -10, 0, 60);
  text("2000", -10, 0, 120);
  text("3000", -10, 0, 180);
  text("4000", -10, 0, 240);
  text("5000", -10, 0, 300);
  text("6000", -10, 0, 360);


  stroke(100, 100, 100); //Defines label color and size.
  strokeWeight(2);
  fill(16, 70, 100);
  textSize(20);
  

  pushMatrix();
  rotateX(PI/2);
  rotateY(PI/2);
  rotateZ(-PI/2);
  translate(-150, -140, -147);
  text("Free Throw Percentage", 0, 150, 150);
  popMatrix();
  

  pushMatrix();
  rotateX(PI/2);
  rotateY(PI/2);
  rotateZ(0);
  translate(150, -140, -147);
  text("Three Point Percentage", 0, 150, 150);
  popMatrix();
  

  pushMatrix();
  rotateX(0);
  rotateY(0);
  rotateZ(0);
  translate(150, -140, -147);
  text("Field Goal Percentage", 0, 150, 150);
  popMatrix();
}


void drawXZGrid() {
  stroke(0, 100, 100); //Red Grid
  int xgridr = 0; 
  int ygridr = 0; 
  while (ygridr <= 360) {
    while (xgridr <= 360) {
      line(xgridr, 360, 0, xgridr, 0, 0); //Draws one set of lines
      xgridr = xgridr + 30;
    }
    line(0, ygridr, 0, 360, ygridr, 0); //Draws perpendicular set of lines
    ygridr = ygridr +30;
  }
}

void drawXYGrid() {
  stroke(80, 100, 100); //Blue grid
  int xgridr = 0; 
  int ygridr = 0; 
  while (ygridr <= 360) {
    while (xgridr <= 360) {
      line(0, xgridr, 0, 0, xgridr, 360); //Draws one set of lines.
      xgridr = xgridr + 30;
    }
    line(0, 360, ygridr, 0, 0, ygridr); //Draws perpendicular set of lines.
    ygridr = ygridr +30;
  }
}

void drawYZGrid() {
  stroke(30, 100, 100); //Green grid
  int xgridr = 0; 
  int ygridr = 0; 
  while (ygridr <= 360) {
    while (xgridr <= 360) {
      line(0, 0, xgridr, 360, 0, xgridr); //Draws one set of lines.
      xgridr = xgridr + 30;
    }
    line(ygridr, 0, 0, ygridr, 0, 360); //Draws perpendicular set of lines.
    ygridr = ygridr +30;
  }
}
