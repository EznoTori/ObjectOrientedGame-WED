class Player {

  float Playerx = 200;
  float Playery = 200;
  float Psize = 40; // Player width & height
  float speed = 3;

  boolean up;
  boolean down;
  boolean left;
  boolean right;

  Player() {
  }

  void playerMove() {
    if (!startScreen.isActive && !startScreen.isHelp) {
      if (up)    Playery -= speed;
      if (down)  Playery += speed;
      if (left)  Playerx -= speed;
      if (right) Playerx += speed;

      // Keep the entire player inside the screen (this was the hardest trial and error of my life)
      Playerx = constrain(Playerx, 20 + Psize/2, 10 + 380 - Psize + 10);
      Playery = constrain(Playery, 20 + Psize/2, 10 + 380 - Psize + 10);
    }
  }

  void playerDisplay() {
    if (!startScreen.isActive) {
      imageMode(CENTER);
      image(PlayerIm, Playerx, Playery, Psize, Psize);
    }
  }
}
