class StartScreen {
  boolean isActive = true; // Tracks whether the start screen is open
  boolean isHelp = false; // checks weather the help screen is open

  StartScreen() {
  }

  void StartDisplay() {
    rectMode(CORNERS);
    noFill();
    stroke(255);
    strokeWeight(4);

    // Draw the boxes
    rect(100, 40, 300, 100);  // title box
    rect(120, 260, 280, 320); // help button
    stroke(0, 255, 25);
    rect(120, 160, 280, 220); // play button

    stroke(255, 0, 0);
    rect(20, 340, 80, 380);   // quit button

    // Set up text styling
    textAlign(CENTER, CENTER);
    fill(255);

    // Title text
    textSize(29);
    text("SawsSawsSaws", 200, 70);

    // Play quit Help text
    textSize(20);
    fill(0, 255, 25);
    text("Play", 200, 190);
    fill(255);
    textSize(20);
    text("WASD to move.", 200, 280);
    text("Dodge the Saws.",200,300);
    fill(255, 0, 0);
    textSize(16);
    text("Quit", 50, 360);
  }

  void checkButtons() {
    // play button
    if (mouseX > 120 && mouseX < 280 && mouseY > 160 && mouseY < 220) {
      isActive = false; // Closesstart screen
    }
    //help Buton
    if (mouseX > 120 && mouseX < 280 && mouseY >  260 && mouseY <320) {
      isHelp = true; //opens help screen
    }
    // quit button
    if (mouseX > 20 && mouseX < 80 && mouseY > 340 && mouseY < 380) {
      exit(); // closes Processing window
    }
  }
}
