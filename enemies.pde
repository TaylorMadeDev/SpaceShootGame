// Enemy base class
abstract class Enemy {
  float x, y;
  float speed;
  float r = 15;
  int health;

  Enemy(int round) {
    // spawn enemy on a random edge of the screen
    int side = int(random(4));
    if (side == 0) { 
      x = random(width); 
      y = 0; 
    } else if (side == 1) { 
      x = random(width); 
      y = height; 
    } else if (side == 2) { 
      x = 0; 
      y = random(height); 
    } else { 
      x = width; 
      y = random(height); 
    }
    health = 1;
  }

  abstract void update(float tx, float ty);

  void display() {
    fill(200, 50, 50);
    ellipse(x, y, r*2, r*2);
  }

  void takeDamage(int dmg) {
    health -= dmg;
  }

  boolean isDead() {
    return health <= 0;
  }
}

// normal basic enemy
class NormalEnemy extends Enemy {
  NormalEnemy(int round) {
    super(round);
    speed = 1.5 + 0.2 * round; // gets faster every round
  }

  void update(float tx, float ty) {
    float angle = atan2(ty - y, tx - x);
    x += cos(angle) * speed;
    y += sin(angle) * speed;
  }
}

// faster enemy type
class FastEnemy extends Enemy {
  FastEnemy(int round) {
    super(round);
    speed = 3 + 0.3 * round; 
  }

  void update(float tx, float ty) {
    float angle = atan2(ty - y, tx - x);
    x += cos(angle) * speed;
    y += sin(angle) * speed;
  }

  void display() {
    fill(50, 200, 50);
    ellipse(x, y, r*1.5, r*1.5); // smaller and green
  }
}

// tanky slow enemy
class TankEnemy extends Enemy {
  TankEnemy(int round) {
    super(round);
    speed = 0.8;
    health = 5 + round; // very tough
  }

  void update(float tx, float ty) {
    float angle = atan2(ty - y, tx - x);
    x += cos(angle) * speed;
    y += sin(angle) * speed;
  }

  void display() {
    fill(50, 50, 200);
    rect(x-20, y-20, 40, 40); // big square
  }
}

// picks a random enemy type based on chance
Enemy randomEnemy(int round) {
  print("FORTNITE");
  // change these numbers to change the spawn chance
  float normalChance = 0.7;
  float fastChance   = 0.2;
  float tankChance   = 0.1;

  float pick = random(1); // gives number between 0 and 1

  if (pick < normalChance) {
    return new NormalEnemy(round);
  } else if (pick < normalChance + fastChance) {
    return new FastEnemy(round);
  } else {
    return new TankEnemy(round);
  }
}
