class Saws {

  PVector position;
  PVector velocity;
  PVector accseloration;
  float SawsSize = 40;

  Saws() {
    position = new PVector (random(20, 380), random(20, 380));
    velocity = new PVector(random(1, 2), random(1, 2)); 
    accseloration = new PVector( 0.000000001,0.000000001); //adds every frame
  }
  void SawsMove() {
    position.x = constrain(position.x, 20, 380);
    position.y = constrain(position.y, 0, 380);
    position.x += velocity.x;
    position.y += velocity.y;
    velocity.x += accseloration.x;
    velocity.y += accseloration.y;

    if (position.x - SawsSize/2 <= 20 + 1) { // wall bounces
      velocity.x *= -1; //left wall
    }
    if (position.x + SawsSize/2 >= 380 - 1) {
      velocity.x *= -1; // right wall
    }
    if (position.y - SawsSize/2 <= 20 - 1) {
      velocity.y *= -1; // norht wall
    }
    if (position.y + SawsSize/2 >= 380 + 1) {
      velocity.y *= -1; // bottom wall
    }
  }
  
  void SawsDisplay() {
    if (!startScreen.isActive) {
      fill(255);
      stroke(25);
      ellipse(position.x, position.y, SawsSize, SawsSize);
    }
  }
  void SawsContact(float x, float y, float size, boolean isSaw) { // saws contact with Player
    if (dist(position.x, position.y, x, y) <= SawsSize/2 + size/2) {
      if (isSaw) {
        velocity.y *= -1;
      } else {
        println("yeowch");
        gameover.gameOver = true;
        
      }
    }
  }
}
