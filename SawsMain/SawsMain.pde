// the start of SAWS SAWS SAWS
PImage PlayerIm;

StartScreen startScreen; // declare classes
Screen screen;
HelpScreen helpScreen;
Player player;

void setup() {
  size(400, 400);
  rectMode(CORNER);
  startScreen = new StartScreen();
  screen = new Screen();
  helpScreen = new HelpScreen();
  player = new Player();
  PlayerIm = loadImage("Stickman.png");
}

void draw() {
  background(100);

  if (startScreen.isActive) {
    startScreen.StartDisplay();
  } else {
    screen.ScreenDisplay(); // Runs game screen once Play is clicked
  }
  player.playerDisplay();
  player.playerMove();
  helpScreen.HelpDisplay();
}
void mousePressed() {
  if (startScreen.isActive) {
    startScreen.checkButtons();
  }
}
void keyPressed() {
  if (key == 'w' || key == 'W') player.up = true;
  if (key == 's' || key == 'S') player.down = true;
  if (key == 'a' || key == 'A') player.left = true;
  if (key == 'd' || key == 'D') player.right = true;
}

void keyReleased() {
  if (key == 'w' || key == 'W') player.up = false;
  if (key == 's' || key == 'S') player.down = false;
  if (key == 'a' || key == 'A') player.left = false;
  if (key == 'd' || key == 'D') player.right = false;
}
