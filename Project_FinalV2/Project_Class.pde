class Entry
{
  float cx, cy;                 
  float size = 80;              
  String mode, agent, gun, skin;
  boolean win, close;

  Entry(float cx, float cy, String mode, String agent, String gun, String skin, String match, String close)
  {
    this.cx = cx;
    this.cy = cy;
    this.mode = mode;
    this.agent = agent;
    this.gun = gun;
    this.skin = skin;
    this.win = match.equals("Win");     
    this.close = close.equals("Yes");   
  }

  void display()
  {
    float opacity;
    if (close)
    {
      opacity = 255;
    }
    else
    {
      opacity = 127;
    }
    color c = findColour(agent, agentNames, agentCols, #969696);

    if (win)
    {
      stroke(lerpColor(c, color(0), 0.5), opacity);
      strokeWeight(5);
    }
    else
    {
      noStroke();
    }

    fill(c, opacity);
    if (mode.equals("Swiftplay"))
    {
      ellipse(cx, cy, size, size);
    }
    else if (mode.equals("Unrated"))
    {
      triangle(cx, cy - size / 2, cx - size / 2, cy + size / 2, cx + size / 2, cy + size / 2);
    }
    else
    {
      rect(cx, cy, size, size);
    }

    int n = 3;
    if (gun.equals("Warden"))  n = 1;
    if (gun.equals("Phantom")) n = 2;

    color s = findColour(skin, skinNames, skinCols, #808080);
    stroke(255, opacity);
    strokeWeight(1);
    fill(s, opacity);
    for (int i = 0; i < n; i++)
    {
      ellipse(cx + (i - (n - 1) / 2.0) * 16, cy + 8, 12, 12);
    }
  }
}
