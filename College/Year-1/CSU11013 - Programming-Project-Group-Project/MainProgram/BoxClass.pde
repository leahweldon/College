// This class the cube object, with parameters from the plotter and is used in the 3D graph
// Created by L.W

class Cube {

  float cubeColor;
  float cubeXPos;
  float cubeYPos;
  float cubeZPos;
  String playerData;
  String playerName;

  Cube(String tempData, String tempName, float tempCubeColor, float tempCubeXPos, float tempCubeYPos, float tempCubeZPos) {
    playerData = tempData;     // This takes the input information and passes
    playerName = tempName;     // it into the cube object.
    cubeColor = tempCubeColor;
    cubeXPos = tempCubeXPos;
    cubeYPos = tempCubeYPos;
    cubeZPos = tempCubeZPos;
  }

  void makeCube() { 

    pushMatrix();
    translate(cubeXPos, cubeYPos, cubeZPos); //Translates cube to defined position.

    rotateY(frameCount/100.0); // This rotates each individual cube upon its local
    rotateX(frameCount/100.0); // axis because it's within a push/pop matrix.
    rotateZ(frameCount/100.0);  

    stroke(0); // Sets the stroke to black for contrast
    strokeWeight(2);
    colorMode(HSB);
    fill(cubeColor, 100, 100); // Cube color is the 4th dimension.
    box(10); // Actually draws the box.
    popMatrix();
  }

  void makeText() { 
    pushMatrix();
    textMode(MODEL);
    noStroke();
    textSize(10);
    textAlign(RIGHT); // Right aligns for better positioning.
    text(playerData, cubeXPos-10, cubeYPos+3, cubeZPos);
    textAlign(LEFT);  // Left aligns for better positioning.
    text(playerName, cubeXPos+10, cubeYPos+3, cubeZPos);
    popMatrix();
  }
}
