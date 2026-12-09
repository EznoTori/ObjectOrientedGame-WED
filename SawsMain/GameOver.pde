class GameOver {

  boolean gameOver = false;

  GameOver() {
  }

  void End(int sawCount) {
    if (gameOver == true) {
      if (gameOver == true) {
        background(0); // Black background
        textAlign(CENTER, CENTER);
        imageMode(CENTER);
        image(GameOIm,200,200,400,400);
        fill(255, 0, 0);
        fill(255, 0, 0);
        textSize(16);
        fill(255);
        text("Press 'R' to Restart", width / 2, height / 2 + 40);
        text("Score: " + sawCount, width / 2, height / 2 + 60);

      }
    }
  }
}
