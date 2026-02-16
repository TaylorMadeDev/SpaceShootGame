PFont Font;
JSONArray highScores;

highscoreUtil highscores;


// automatically sets up scores
// Screens
byte menuScreen = 1;
byte gameScreen = 2;
byte settingsScreen = 3;
byte gameOverScreen = 4;
byte highscoreEntryScreen = 5;
byte highScoresScreen = 6;
byte currentScreen = 1;

String fileName = "data/highscores.json";

void setup() {
  highscores = new highscoreUtil();  // automatically loads or creates the JSON
  print(highscores.isLeaderboard(1));
  size(640, 640);

  int dw = displayWidth;
  int dh = displayHeight;

  // save base centered position
  baseX = (dw - width) / 2;
  baseY = (dh - height) / 2;
  windowMove(baseX, baseY);

  enemies = new ArrayList<Enemy>();

  // Load Images
  heart = loadImage("Heart.png");

  Font = createFont("Pixeled", 32);
  textFont(Font, 128);

  for (int i = 0; i < stars.length; i++) {
    stars[i] = new Star();
  }
}


void draw() {
  switch(currentScreen) {
  case 1:
    drawMenuScreen();
    break;
  case 2:
    drawGameScreen();
    break;
  case 3:
    drawSettingsScreen();
    break;
  case 4:
    drawGameOverScreen();
    break;
  case 5:
    drawHighscoreEntryScreen();
    break;
  case 6:
    drawHighScoresScreen();
    break;
  }
}


// Global Functions

void keyPressed() {
  if (keyCode == ESC) {
    currentScreen = menuScreen;  // go back to main menu
    key = 0;
  }
   if (currentScreen == highscoreEntryScreen) {
    if (keyCode == UP) {
      char c = nameLetters[currentLetterIndex].charAt(0);
      c = (char)((c - 'A' + 1) % 26 + 'A'); 
      nameLetters[currentLetterIndex] = str(c);
    } else if (keyCode == DOWN) {
      char c = nameLetters[currentLetterIndex].charAt(0);
      c = (char)((c - 'A' - 1 + 26) % 26 + 'A');
      nameLetters[currentLetterIndex] = str(c);
    } else if (keyCode == LEFT) {
      currentLetterIndex = max(0, currentLetterIndex - 1);
    } else if (keyCode == RIGHT) {
      currentLetterIndex = min(2, currentLetterIndex + 1);
    } else if (key == ENTER || key == RETURN) {
      String playerName = nameLetters[0] + nameLetters[1] + nameLetters[2];
      highscores.addScore(playerName, score);
      enteringName = false;
      currentScreen = highScoresScreen;
    }
  }
}

void mousePressed() {
  if (currentScreen == menuScreen) {
    if (playButton.isHovered()) currentScreen = gameScreen;
    if (optionsButton.isHovered()) currentScreen = settingsScreen;
    if (highScoreButton.isHovered()) currentScreen = highScoresScreen;
    if (quitButton.isHovered()) exit();
  }
  if (currentScreen == gameScreen) {
    projectiles.add(new Projectile(playerX, playerY, mouseX, mouseY));
  }
  if (currentScreen == settingsScreen) {
    if (difficultyButton.isHovered()) difficultyButton.handleClick();
    if (shakeButton.isHovered()) shakeButton.handleClick();
    print(screenShakeEnabled);
  }
  if (currentScreen == highscoreEntryScreen) {
    for (int i = 0; i < 3; i++) {
      float x = width/2 - 120 + i * 120;
      float y = height/2;

      // UP ARROW CLICK
      if (dist(mouseX, mouseY, x, y - 80) < 20) {
        char c = nameLetters[i].charAt(0);
        c = (char)((c - 'A' + 1) % 26 + 'A');
        nameLetters[i] = str(c);
      }

      // DOWN ARROW CLICK
      if (dist(mouseX, mouseY, x, y + 80) < 20) {
        char c = nameLetters[i].charAt(0);
        c = (char)((c - 'A' - 1 + 26) % 26 + 'A');
        nameLetters[i] = str(c);
      }
    }
}
}
