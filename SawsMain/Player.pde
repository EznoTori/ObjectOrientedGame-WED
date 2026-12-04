class Player {

  float x = 200; // Starting X position
  float y = 200; // Starting Y position
  float size = 40; // Player width & height
  float speed = 4;
  boolean up;
  boolean down;
  boolean left;
  boolean right;

  Player() {
  }

  void playerMove() {
    if (!startScreen.isActive && !startScreen.isHelp) {
      if (up)    y -= speed;
      if (down)  y += speed;
      if (left)  x -= speed;
      if (right) x += speed;

      // Keep the entire player inside the screen (this was the hardest trial and error of my life)
      x = constrain(x, 20 + size/2, 10 + 380 - size + 10);
      y = constrain(y, 20 + size/2, 10 + 380 - size + 10);
    }
  }

  void playerDisplay() {
    if (!startScreen.isActive) {
      imageMode(CENTER);
      image(PlayerIm, x, y, size, size);
    }
  }
}
