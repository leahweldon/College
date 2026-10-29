class Screen {
  ArrayList screenWidgets;
  color screenColor;
  PImage backG;
  
  Screen(color screenColor, PImage backG) {
    screenWidgets=new ArrayList();
    this.screenColor=screenColor;
    this.backG = backG;
  }
  void add(Widget w) {
    screenWidgets.add(w);
  }

  void draw() {
    background(backG);
    for (int i = 0; i<screenWidgets.size(); i++) {
      Widget aWidget = (Widget)screenWidgets.get(i);
      aWidget.draw();
    }
  }
  int getEvent(int mx, int my) {
    for (int i = 0; i<screenWidgets.size(); i++) {
      Widget aWidget = (Widget) screenWidgets.get(i);
      int event = aWidget.getEvent(mouseX, mouseY);
      if (event != 0) {
        return event;
      }
    }
    return 0;
  }
  
  
  
}
