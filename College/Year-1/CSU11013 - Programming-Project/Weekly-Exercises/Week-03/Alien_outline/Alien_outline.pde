Alien theAliens[];
PImage normalAlienImg, explodeAlienImg;

void settings(){
  size(SCREENX, SCREENY);
}

void setup(){
  
  normalAlienImg= loadImage("invader.gif");
  explodeAlienImg = loadImage("exploding.GIF"); 
  theAliens = new Alien[10];
  init_aliens(theAliens,normalAlienImg, explodeAlienImg);
}

void init_aliens(Alien baddies[], PImage baddy, PImage explode){
  for(int i = 0; i<baddies.length; i++){ 
    baddies[i] = new Alien(MARGIN*i*(baddy.width+GAP), MARGIN, baddy, explode);
  }
}

void draw(){
  background(0);
    for(int i = 0; i<theAliens.length; i++){
      theAliens[i].move();
      theAliens[i].draw();
      if(random(0, 500)<1)theAliens[i].die();
    }
  }
