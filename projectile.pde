class Projectile {
  float x, y;       // position
  float vx, vy;     // velocity
  float speed = 8;  // projectile speed
  float r = 5;      // radius

  Projectile(float startX, float startY, float targetX, float targetY) {
    x = startX;
    y = startY;

    // direction towards mouse
    float angle = atan2(targetY - startY, targetX - startX);
    vx = cos(angle) * speed;
    vy = sin(angle) * speed;
  }

  void update() {
    x += vx;
    y += vy;
  }

  void display() {
    fill(255, 200, 0);
    noStroke();
    ellipse(x, y, r*2, r*2);
  }

  boolean offScreen() {
    return (x < 0 || x > width || y < 0 || y > height);
  }
}
