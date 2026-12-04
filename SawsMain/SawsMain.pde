// the start of SAWS SAWS SAWS
StartScreen startScreen; // declare classes
Screen screen;

void setup() {
  size(400, 400);
  rectMode(CORNER);
  startScreen = new StartScreen();
  screen = new Screen();
}

void draw() {
  background(100);
  
  if (startScreen.isActive) {
    startScreen.StartDisplay();
  } else {
    screen.ScreenDisplay(); // Runs game screen once Play is clicked
  }
}

void mousePressed() {
  if (startScreen.isActive) {
    startScreen.checkButtons();
  }
}
