class Button {
  float x, y, w, h;
  String label;
  
  Button(float x, float y, float w, float h, String label) {
    this.x = x;
    this.y = y;
    this.w = w;
    this.h = h;
    this.label = label;
  }
  
  void show() {
    if (isHovered()) {
      fill(67, 67, 67);
    } else {
      fill(0);
    }
    stroke(0, 255, 0);
    strokeWeight(2);
    rect(x, y, w, h);
    
    fill(0, 255, 0);
    textAlign(CENTER, CENTER);
    textSize(20);
    text(label, x + w/2, y + h/2);
  }
  
  boolean isHovered() {
    return mouseX > x && mouseX < x + w &&
           mouseY > y && mouseY < y + h;
  }
  
  boolean isClicked() {
    return isHovered() && mousePressed;
  }
}


class SettingsButton {
  float x, y, w, h;
  String label;          
  String[] options;      
  int currentIndex;      
  boolean isToggle;      

  // New constructor: automatically detect defaultIndex from value
  SettingsButton(float x, float y, float w, float h, String label, String[] options, String defaultValue) {
    this.x = x;
    this.y = y;
    this.w = w;
    this.h = h;
    this.label = label;
    this.options = options;
    this.isToggle = options.length == 2;

    // find the index of the default value in options
    this.currentIndex = 0;
    for (int i = 0; i < options.length; i++) {
      if (options[i].equals(defaultValue)) {
        this.currentIndex = i;
        break;
      }
    }
  }

  void show() {
    if (isHovered()) fill(67, 67, 67);
    else fill(0);

    stroke(0, 255, 0);
    strokeWeight(2);
    rect(x, y, w, h);

    fill(0, 255, 0);
    textAlign(CENTER, CENTER);
    textSize(20);
    text(getLabel(), x + w/2, y + h/2);
  }

  String getLabel() {
    return label + ": " + options[currentIndex];
  }

  boolean isHovered() {
    return mouseX > x && mouseX < x + w &&
           mouseY > y && mouseY < y + h;
  }

  void handleClick() {
    currentIndex = (currentIndex + 1) % options.length;
  }

  String getValue() {
    return options[currentIndex];
  }
}
