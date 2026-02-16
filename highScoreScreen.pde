// Vars
String[] nameLetters = {"A", "A", "A"};
int currentLetterIndex = 0;
boolean enteringName = false;


void drawHighScoresScreen() {

  highScores = loadJSONArray("data/highscores.json");
  for (int i = 0; i < highScores.size(); i++) {
    JSONArray values = highScores.getJSONArray(i);
    print(values);
  }

  
  
}

void drawHighscoreEntryScreen() {
  background(0);
  fill(255);
  textAlign(CENTER, CENTER);

  // ===== TITLE =====
  textSize(32);
  text("NEW HIGH SCORE!", width/2, 100);
  textSize(24);
  text("ENTER YOUR NAME", width/2, 150);
  
  // ===== LETTERS =====
  textSize(80);
  for (int i = 0; i < 3; i++) {
    float x = width/2 - 120 + i * 120;
    float y = height/2;

    // highlight the selected letter
    if (i == currentLetterIndex) fill(0, 255, 0);
    else fill(200);

    text(nameLetters[i], x, y);

    // ===== UP ARROW =====
    textSize(32);
    if (i == currentLetterIndex) fill(0, 255, 0);
    else fill(150);
    text("▲", x, y - 80);

    // ===== DOWN ARROW =====
    if (i == currentLetterIndex) fill(0, 255, 0);
    else fill(150);
    text("▼", x, y + 80);

    // restore text size for next letter
    textSize(80);
  }

  // ===== INSTRUCTIONS =====
  textSize(20);
  fill(255);
  text("Use ↑↓ or click arrows | ←→ to move | ENTER to confirm", width/2, height - 100);
}
