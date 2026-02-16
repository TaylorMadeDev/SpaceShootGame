Star[] stars = new Star[100];
Button playButton, optionsButton, highScoreButton, quitButton;


void drawMenuScreen() {
  // Variables
  float bw = 200;
  float bh = 50;
  
  background(0);
  
  fill(0, 255, 0);
  

  textAlign(CENTER, CENTER);
  textSize(32);
  text("SPACE DEFENDER", width/2, 150);
  
      // Render stars first so they are behind
    for (int i = 0; i < stars.length; i++) {
    stars[i].update();
    stars[i].show();
  }
  
  
  
  playButton = new Button(width/2 - bw/2, 280, bw, bh, "PLAY");
  optionsButton = new Button(width/2 - bw/2, 350, bw, bh, "SETTINGS");
  highScoreButton = new Button(width/2 - bw/2, 420, bw, bh, "HIGHSCORES");
  quitButton = new Button(width/2 - bw/2, 490, bw, bh, "QUIT");
  
  playButton.show();
  optionsButton.show();
  highScoreButton.show();
  quitButton.show();
  
}
