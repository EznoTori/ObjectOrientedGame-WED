class Saws {

  PVector position;
  PVector velocity;
  PVector accseloration;
  float SawsSize = 35;

  Saws() {
    position = new PVector (200, 100);
    velocity = new PVector(random(1,2), random(1, 2));
    accseloration = new PVector( 0.00000001, 0.00000001); //adds every frame
  }
  void SawsMove() {
    position.x = constrain(position.x, 20, 380);
    position.y = constrain(position.y, 0, 380);
    position.x += velocity.x;
    position.y += velocity.y;
    velocity.x += accseloration.x;
    velocity.y += accseloration.y;

// wall bounces SOURCED FROM POP Quiz 6
    if (position.x - SawsSize/2 <= 20 + 1) { 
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
// wall bounces SOURCED FROM POP Quiz 6 values are changed and needed to restrict to the play area https://slate.sheridancollege.ca/d2l/le/content/1531724/viewContent/19864860/View 

  void SawsDisplay() {
    if (!startScreen.isActive) {
      fill(255);
      stroke(25);
      imageMode(CENTER);
      image(SawIm,position.x, position.y, SawsSize, SawsSize);
    }
  }
  void SawsContact(float x, float y, float size, boolean isSaw) { // saws contact with Player
    if (dist(position.x, position.y, x, y) <= SawsSize/2 + size/2) {
      if (isSaw) { // saw colision
        velocity.y *= -1; //if * by -1 causes change in y pos
      } else {
        println("yeowch");
        gameover.gameOver = true;
      }
    }
  }
}
