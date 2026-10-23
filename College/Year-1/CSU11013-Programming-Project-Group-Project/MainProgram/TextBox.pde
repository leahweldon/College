class TextBox{
   int x; int y; int boxWidth; int boxHeight; String stats;
    TextBox(int x, int y, int boxWidth, int boxHeight, String stats){
        this.x = x;
        this.y = y;
        this.boxWidth = boxWidth;
        this.boxHeight = boxHeight;
        this.stats = stats;
    }

    void draw(){
        drawBox();
        drawText();  
    }

    void drawBox(){
        stroke(255);
        fill(0);
        rect(x, y, boxWidth, boxHeight);
    }

    void drawText(){
        textAlign(LEFT);
        textSize(15);
        fill(#4169e1);
        text(stats, x+5, y+30);
    }
}
