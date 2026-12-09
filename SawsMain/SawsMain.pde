// the start of SAWS SAWS SAWS
PImage PlayerIm;
int sawTimer = 0;
int sawCount = 0;

StartScreen startScreen; // declare classes
Screen screen;

Player player;
GameOver gameover;


ArrayList<Saws> saws = new ArrayList<Saws>(); // saw array


void setup() {
  frameRate(60);
  size(400, 400);
  rectMode(CORNER);
  startScreen = new StartScreen();
  screen = new Screen();

  player = new Player();
  gameover = new GameOver();
  saws.add(new Saws());
  PlayerIm = loadImage("Stickman.png");
}

void draw() {
  background(40);
  if (startScreen.isActive) {
    startScreen.StartDisplay();
  } else {
    screen.ScreenDisplay(); // Runs game screen once Play is clicked
  }

  if (gameover.gameOver == true) {
    gameover.End(sawCount);
  } else if (startScreen.isActive) {
    startScreen.StartDisplay();
  } else {
    sawTimer = sawTimer + 1;

    if (startScreen.isActive == false) { // wont start array untill the play button is clicked
      if (sawTimer >= frameRate * 5) { // timer to spawn saws
        saws.add(new Saws());
        sawCount += sawCount +1;
        println("saw");
        sawTimer = 0;
        
      }

      for (int i = 0; i < saws.size(); i++) {
        Saws part = saws.get(i);
        part.SawsDisplay();
        part.SawsMove();
        part.SawsContact(player.Playerx, player.Playery, player.Psize, false);
        
      }
      for (int i = 0; i < saws.size(); i++) {
        Saws part = saws.get(i);
        part.SawsContact(part.position.x, part.position.y, part.SawsSize, true); // saw bounce
        for (int q = 0; q < saws.size(); q++) {
          Saws pert = saws.get(q);
          pert.SawsContact(part.position.x, part.position.y, part.SawsSize, true); // Flips Velocity to move saws 
        }
      } //closes the for loop
    }

    player.playerDisplay();//player
    player.playerMove();
    
  }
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

  if (gameover.gameOver == true && (key == 'r' || key == 'R')) {
    gameover.gameOver = false;
    sawCount = 0; // resets score
    saws.clear();           // Remove old saws
    saws.add(new Saws());   // Add 1 starting saw
    sawTimer = 0;           // Reset spawn timer
    player = new Player();  // Reset player position
  }
}
void keyReleased() {
  if (key == 'w' || key == 'W') player.up = false;
  if (key == 's' || key == 'S') player.down = false;
  if (key == 'a' || key == 'A') player.left = false;
  if (key == 'd' || key == 'D') player.right = false;
}
