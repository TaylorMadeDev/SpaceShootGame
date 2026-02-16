// Vars 
float playerX = 320;
float playerY = 320;
float playerSize = 40;
float indicatorLength = 25;

boolean shaking = false;
int shakeStart = 0;
int shakeDuration = 500;
int shakeIntensity = 10; 
int baseX, baseY;

PImage heart;

ArrayList<Enemy> enemies;
ArrayList<Projectile> projectiles = new ArrayList<Projectile>();

int lives = 3;
int score = 0;
int level = 1;
int timeElapsed = 0; 

// spawn timer
int lastSpawnTime = 0; 
int spawnDelay = 2000;   // 2000ms = 2 seconds



// Game Screen
void drawGameScreen() {
    // Load Images
  heart = loadImage("Heart.png");
  
  background(0);
  
  for (int i = 0; i < stars.length; i++) {
    stars[i].update();
    stars[i].show();
  }

  timeElapsed = millis() / 1000;

  // ========= HUD =========
  fill(255);
  textAlign(LEFT, TOP);
  textSize(16);
  text("SCORE: " + score, 20, 20);

  textAlign(CENTER, TOP);
  text("LEVEL " + level + " | " + timeElapsed + "s", width/2, 20);
  
  // draw hearts equal to lives
  for (int i = 0; i < lives; i++) {
    image(heart, 20 + i * 70, height - 70, 64, 64);  
    // (20, height-70) is bottom-left corner, shift each heart 70px right
  }


  // ========= Player =========
  fill(0,200,0);
  ellipse(playerX, playerY, playerSize, playerSize);
  float angle = atan2(mouseY - playerY, mouseX - playerX);
  pushMatrix();
  translate(playerX, playerY);
  rotate(angle);
  stroke(0, 255, 0);
  strokeWeight(10);
  line(0, 0, indicatorLength, 0);
  popMatrix();

  // ========= Enemies =========
  if (millis() - lastSpawnTime > spawnDelay) {
    enemies.add(randomEnemy(level));
    lastSpawnTime = millis();
  }

  // update and draw enemies
  for (int i = 0; i < enemies.size(); i++) {
    Enemy e = enemies.get(i);
    e.update(playerX, playerY);
    e.display();
  }
  
  for (int i = enemies.size()-1; i >= 0; i--) {  // loop backwards so we can remove
  Enemy e = enemies.get(i);
  e.update(playerX, playerY);
  e.display();

  // check collision with player
  float d = dist(playerX, playerY, e.x, e.y);
  if (d < (playerSize/2 + e.r)) {
    lives--;            // lose a life
    enemies.remove(i);  // remove enemy after it hits
    
  if (lives <= 0) {
    currentScreen = 4; // game mover
  }
    
      // start shake
  shaking = true;
  shakeStart = millis();
  }
  }
  
  // ========= Projectiles =========
  // Update and draw projectiles
for (int i = projectiles.size()-1; i >= 0; i--) {
  Projectile p = projectiles.get(i);
  p.update();
  p.display();

  if (p.offScreen()) {
    projectiles.remove(i);
    continue;
  }

  // check collision with enemies
  for (int j = enemies.size()-1; j >= 0; j--) {
    Enemy e = enemies.get(j);
    float d = dist(p.x, p.y, e.x, e.y);
    if (d < p.r + e.r) {
      enemies.remove(j);
      projectiles.remove(i);
      score += 10;
      break;
    }
  }
}

// Shaking time
if (screenShakeEnabled && shaking) {
  if (millis() - shakeStart < shakeDuration) {
    int dx = int(random(-shakeIntensity, shakeIntensity));
    int dy = int(random(-shakeIntensity, shakeIntensity));
    windowMove(baseX + dx, baseY + dy);
  } else {
    shaking = false;
    windowMove(baseX, baseY);
  }
}


  
  
}

void drawGameOverScreen() {

  if (highscores.isLeaderboard(score)) {
    currentScreen = highscoreEntryScreen;
  }
  background(100, 0, 0);
  fill(0, 255, 0);
  textAlign(CENTER, CENTER);
  textSize(32);
  text(String.format("Score: %s", score), width/2, height/2+50);
  text(String.format("Level: %s", level), width/2, height/2+100);
  text(String.format("Time Elapsed: %s", timeElapsed), width/2, height/2+150);
  text("GAME OVER", width/2, height/2);
}
