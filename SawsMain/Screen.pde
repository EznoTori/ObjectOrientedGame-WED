class Screen {

  Screen() {
  }
  void ScreenDisplay() {
    rectMode(CORNERS);
    fill(100);
    stroke(255); // white boarder + screen
    strokeWeight(4);
    
    rect(20, 20, 380, 380);
    
    fill(255,0,0);
    stroke(0);
    rect(180,80,220,120);
  }
}
