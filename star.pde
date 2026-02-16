class Star {
  float x;
  float y;
  float z;
  float brightness;
  float speedX;
  float speedY;
  
  Star() {
    x = random(0, width);
    y = random(0, height);
    z = random(1, 10);
    
    // tiny random drift speed (closer stars move slightly faster)
    speedX = random(-0.2, 0.2) / z;
    speedY = random(-0.2, 0.2) / z;
  }
    
  void update() {
    // Flicker brightness
    brightness = random(150, 255);
    
    // Drift
    x += speedX;
    y += speedY;
    
    // Wrap around screen edges
    if (x < 0) x = width;
    if (x > width) x = 0;
    if (y < 0) y = height;
    if (y > height) y = 0;
  }
    
  void show() {
    fill(brightness);
    noStroke();
    float r = map(z, 1, 10, 4, 1);
    ellipse(x, y, r, r);
  }
}
