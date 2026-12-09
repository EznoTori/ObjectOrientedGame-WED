class StartScreen {
  boolean isActive = true; // Tracks whether the start screen is open
  boolean isHelp = false; // checks weather the help screen is open

  StartScreen() {
  }

  void StartDisplay() {
   imageMode(CENTER);
   image(StartIm,200,200,400,400);
}
  void checkButtons() {
    // play button
    if (mouseX > 120 && mouseX < 280 && mouseY > 160 && mouseY < 220) {
      isActive = false; // Closesstart screen
    }
    // quit button
    if (mouseX > 20 && mouseX < 80 && mouseY > 340 && mouseY < 380) {
      exit(); // closes Processing window
    }
  }
}
