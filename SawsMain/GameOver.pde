class GameOver {

  boolean gameOver = false;

  GameOver() {
  }

  void End(int sawCount) {
    if (gameOver == true) {
      if (gameOver == true) {
        background(0); // Black background
        fill(255, 0, 0); // Red text
        textAlign(CENTER, CENTER);
        textSize(32);
        text("GAME OVER", width / 2, height / 2);
        textSize(16);
        fill(255);
        text("Press 'R' to Restart", width / 2, height / 2 + 40);
        text("Score: " + sawCount, width / 2, height / 2 + 60);
        fill(255, 0, 0);
        fill(255, 0, 0);
        textSize(16);
        text("T to Quit", 50, 360);
      }
    }
  }
}
