class Entry
{
  float cx;        
  float cy;        
  float size;
  String agent;
  String gun;
  String skin;
  boolean win;
  boolean close;

  Entry(float cx, float cy, float size, String agent, String gun, String skin, String match, String close)
  {
    this.cx = cx;
    this.cy = cy;
    this.size = size;
    this.agent = agent;
    this.gun = gun;
    this.skin = skin;
    this.win = match.equals("Win");
    this.close = close.equals("Yes");
  }

  color agentColour()
  {
    if (agent.equals("Gekko"))   return color(0, 200, 0);
    if (agent.equals("Omen"))    return color(128);          // Grey
    if (agent.equals("Yoru"))    return color(0, 0, 255);
    if (agent.equals("Phoenix")) return color(255, 140, 0);  // Orange
    return color(150);
  }

  color skinColour()
  {
    if (skin.equals("Xerofang")) return color(255, 0, 0);
    if (skin.equals("Recon"))    return color(135, 206, 250); // Light blue
    if (skin.equals("Base"))     return color(255, 255, 0);   // Yellow
    if (skin.equals("RGX"))      return color(255);
    if (skin.equals("Ayakashi")) return color(0);
    return color(128);
  }

  int dotCount()
  {
    if (gun.equals("Warden"))  return 1;
    if (gun.equals("Phantom")) return 2;
    return 3;
  }

  
  void drawShape()
  {
  }

  
  void display()
  {
    float opacity = 255;
    if (close == false)
    {
      opacity = 127;
    }

    color c = agentColour();

    if (win)
    {
      color dark = lerpColor(c, color(0), 0.5);
      stroke(red(dark), green(dark), blue(dark), opacity);
      strokeWeight(5);
    } else
    {
      noStroke();
    }

    fill(red(c), green(c), blue(c), opacity);
    drawShape();

    // Dots
    int n = dotCount();
    color s = skinColour();
    stroke(255, opacity);
    strokeWeight(1);
    fill(red(s), green(s), blue(s), opacity);
    for (int i = 0; i < n; i++)
    {
      float dotX = cx + (i - (n - 1) / 2.0) * 16;
      ellipse(dotX, cy + 8, 12, 12);
    }
  }
}


class CircleEntry extends Entry
{
  CircleEntry(float cx, float cy, float size, String agent, String gun, String skin, String match, String close)
  {
    super(cx, cy, size, agent, gun, skin, match, close);
  }

  void drawShape()
  {
    ellipse(cx, cy, size, size);
  }
}

class TriangleEntry extends Entry
{
  TriangleEntry(float cx, float cy, float size, String agent, String gun, String skin, String match, String close)
  {
    super(cx, cy, size, agent, gun, skin, match, close);
  }

  void drawShape()
  {
    triangle(cx, cy - size / 2, cx - size / 2, cy + size / 2, cx + size / 2, cy + size / 2);
  }
}

class SquareEntry extends Entry
{
  SquareEntry(float cx, float cy, float size, String agent, String gun, String skin, String match, String close)
  {
    super(cx, cy, size, agent, gun, skin, match, close);
  }

  void drawShape()
  {
    rectMode(CENTER);
    rect(cx, cy, size, size);
  }
}
