boolean screenShakeEnabled = true;

// Instead of passing an index, we pass the current variable value
SettingsButton shakeButton = new SettingsButton(170, 210, 300, 40, "Screen Shake", new String[]{"ON","OFF"}, screenShakeEnabled ? "ON" : "OFF");
SettingsButton difficultyButton = new SettingsButton(170, 150, 300, 40, "Difficulty", new String[]{"Easy","Normal","Hard"}, "Normal");

void drawSettingsScreen() {
  background(20, 20, 60);

  difficultyButton.show();
  shakeButton.show();

  // Apply value to game variable
  screenShakeEnabled = shakeButton.getValue().equals("ON");
}
