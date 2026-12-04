// the start of SAWS SAWS SAWS
PImage PlayerIm;

StartScreen startScreen; // declare classes
Screen screen;
HelpScreen helpScreen;

void setup() {
  size(400, 400);
  rectMode(CORNER);
  startScreen = new StartScreen();
  screen = new Screen();
  helpScreen = new HelpScreen();
  PlayerIm = loadImage("Stickman.png");
}

void draw() {
  background(100);
  
  if (startScreen.isActive) {
    startScreen.StartDisplay();
  } else {
    screen.ScreenDisplay(); // Runs game screen once Play is clicked
    helpScreen.HelpDisplay();
  }

}

void mousePressed() {
  if (startScreen.isActive) {
    startScreen.checkButtons();
  }
}
