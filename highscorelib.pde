class highscoreUtil {
  JSONArray highScores;

  highscoreUtil() {
    highScores = loadJSONArray("data/highscores.json");

    if (highScores == null) {
      println("No highscores found, creating new file...");
      setupScore();
    }
  }
  
  JSONArray getScores() {
    return highScores;
  }

  boolean isLeaderboard(int score) {
    if (highScores.size() < 10) {
      return true;
    } else {
      return false;
    }

  }
  void setupScore() {
    highScores = new JSONArray();

    JSONObject score = new JSONObject();
    score.setInt("id", 1);
    score.setString("name", "TAD");
    score.setInt("score", 696969);

    highScores.append(score);

    saveJSONArray(highScores, "data/highscores.json");
    println("Highscore file created");
  }

void addScore(String name, int score) {
  highScores = loadJSONArray("data/highscores.json");

  JSONObject newScore = new JSONObject();
  newScore.setInt("id", highScores.size() + 1);
  newScore.setString("name", name);
  newScore.setInt("score", score);

  JSONArray newList = new JSONArray();
  boolean inserted = false;

  for (int i = 0; i < highScores.size(); i++) {
    JSONObject existing = highScores.getJSONObject(i);
    int existingScore = existing.getInt("score");

    // Insert before lower score
    if (!inserted && score > existingScore) {
      newList.append(newScore);
      inserted = true;
    }

    newList.append(existing);
  }

  // If never inserted and still less than 10, append to end
  if (!inserted && newList.size() < 10) {
    newList.append(newScore);
  }

  // Trim to top 10
  while (newList.size() > 10) {
    newList.remove(newList.size() - 1);
  }

  highScores = newList;
  saveJSONArray(highScores, "data/highscores.json");
}
}
