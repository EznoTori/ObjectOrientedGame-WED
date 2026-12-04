class Saws {

  PVector position;
  PVector velocity;
  PVector accseloration;
  float SawsSize = 30;

  Saws() {
    position = new PVector (random(20, 380), random(20, 380));
    velocity = new PVector(random(1, 2), random(1, 2));
  }
  void SawsMove() {
    
  }
  void SawsDisplay() {
    if (!startScreen.isActive) {
      fill(255);
      stroke(25);
      ellipse(position.x, position.y, SawsSize, SawsSize);
    }
  }
  void SawsContact(float x, float y, float size) {

    if (dist(position.x, position.y, x, y) <= SawsSize/2 + size/2) {
      exit();

    }
  }
}
