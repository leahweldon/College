
void draw(){
  background(235, 222, 240);
  rectMode(RADIUS);
  ellipseMode(RADIUS);
  
  x += ball_horizontal_speed;
  y += ball_vertical_speed;
  if(x > width + radius) { 
  x = -width/2 - radius; 
  y = random(30, height);
  }
  
  float computerpaddle_y = constrain(y, 59 , height); 
  float playerpaddle_y = constrain(mouseY, 59 , height);

  float py = width-15 - paddle_width - radius;
  if(x == py && y > computerpaddle_y - paddle_height - radius 
  && y < computerpaddle_y + paddle_height + radius) {
  ball_horizontal_speed *= -1;
  if(mouseY != pmouseY) {
  ball_vertical_speed = (mouseY-pmouseY)/2.0;
  if(ball_vertical_speed >  5) { ball_vertical_speed =  5; }
  if(ball_vertical_speed < -5) { ball_vertical_speed = -5; }
  }
 }
  float py1 = 15 + paddle_width + radius;
  if(x == py1 
  && y > playerpaddle_y - paddle_height - radius 
  && y < playerpaddle_y + paddle_height + radius) {
  ball_horizontal_speed *= -1;
  if(mouseY != pmouseY) {
  ball_vertical_speed = (mouseY-pmouseY)/2.0;
  if(ball_vertical_speed >  5) { ball_vertical_speed =  5; }
  if(ball_vertical_speed < -5) { ball_vertical_speed = -5; }
  }
 }

  if(y > height-radius) {
  ball_vertical_speed = ball_vertical_speed * -1;
  }
  if(y < radius+30) {
  ball_vertical_speed = ball_vertical_speed * -1;
  }

  fill(c);
  noStroke();
  ellipse(x, y, radius, radius);

  fill(c);
  rect(width-15, computerpaddle_y, paddle_width, paddle_height);
  rect(15,playerpaddle_y,paddle_width,paddle_height);
  
  fill(133, 193, 233);
  textSize(20);
  text("Player",3,22);
  text("Computer",300,22);
  text(player_score, 150, 22);
  text(computer_score,250,22);
  stroke(c);
  line(0,27,400,27);
 
  if(x < -width/4){
  computer_score = computer_score +1; x = 200;
  }
  if(computer_score >= 3){
  ball_vertical_speed = 0; ball_horizontal_speed = 0;
  text("Game Over\nComputer Wins:(",210,175); 
  }
  if((computer_score == 3  ) && (mousePressed)){
  exit();
  } 
  
  if(x > width){
  player_score = player_score +1; x = 200;
  }
  if(player_score >= 3){
  ball_vertical_speed = 0; ball_horizontal_speed = 0;
  text("Game Over\nyou win!!",60,175);
  }
}
