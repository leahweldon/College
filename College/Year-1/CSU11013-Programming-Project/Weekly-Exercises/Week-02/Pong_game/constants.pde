float x; 
float y; 
float radius = 15; 
float ball_horizontal_speed = 2;
float ball_vertical_speed = 1;

int paddle_width = 10;
int paddle_height = 30; 

int computer_score;
int player_score; 

color c = color(165, 105, 189);

void setup(){
size(400,400);
noStroke();
smooth();
y = height/2;
x = width/2;

} 
