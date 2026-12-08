// Valorant Game Data Visualisation
// Mode = Shape, Agent = Colour, Gun = Dots, Skin = Dot colour,
// Match = Outline, Close = Opacity
// Press SPACE to see the next 25 items.

Table table;
ArrayList<Entry> entries = new ArrayList<Entry>();
int page = 0;
int perPage = 25;
boolean showLegend = false;

void setup()
{
  size(900, 600);

  // Put "Data Collection.csv" inside the sketch's "data" folder
  table = loadTable("Data Collection.csv", "header");

  int count = 0;
  for (TableRow row : table.rows())
  {
    String mode  = row.getString("Mode");
    String agent = row.getString("Agent");
    String gun   = row.getString("Gun (mained)");
    String skin  = row.getString("Skin");
    String match = row.getString("Match");
    String close = row.getString("Close");

    // Work out where this entry sits on its page (5 x 5 grid)
    int spot = count % perPage;
    float cx = 90 + (spot % 5) * 180;
    float cy = 100 + (spot / 5) * 110;
    float size = 80;

    // Each row becomes a NEW instance of a class.
    // The mode decides which class the instance comes from.
    if (mode.equals("Swiftplay"))
    {
      entries.add(new CircleEntry(cx, cy, size, agent, gun, skin, match, close));
    } else if (mode.equals("Unrated"))
    {
      entries.add(new TriangleEntry(cx, cy, size, agent, gun, skin, match, close));
    } else
    {
      entries.add(new SquareEntry(cx, cy, size, agent, gun, skin, match, close));
    }
    count++;
  }
}

void draw()
{
  background(255);

  fill(0);
  textSize(16);
  textAlign(LEFT, CENTER);
  int totalPages = ceil(entries.size() / (float) perPage);
  text("Valorant Data - Page " + (page + 1) + " of " + totalPages + "   (SPACE = next page, L = legend)", 10, 20);

  // Ask each entry on this page to draw itself
  int start = page * perPage;
  for (int i = start; i < start + perPage; i++)
  {
    if (i < entries.size())
    {
      entries.get(i).display();
    }
  }

  if (showLegend)
  {
    drawLegend();
  }
}

void keyPressed()
{
  if (key == 'l' || key == 'L')
  {
    showLegend = !showLegend;
  }

  if (key == ' ')
  {
    page++;
    if (page * perPage >= entries.size())
    {
      page = 0;
    }
  }
}

// ------------------------------------------------------------
// Parent class: every object made from this is one CSV row
// ------------------------------------------------------------
class Entry
{
  float cx;        // centre x
  float cy;        // centre y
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

  // Each child class replaces this with its own shape
  void drawShape()
  {
  }

  // This does the work that a drawEntry(cx, cy, 80) function would do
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

// ------------------------------------------------------------
// Child classes: each draws its own shape
// ------------------------------------------------------------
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

// ------------------------------------------------------------
// Legend (press L to show / hide)
// ------------------------------------------------------------
void drawLegend()
{
  // Panel
  rectMode(CORNER);
  fill(255, 245);
  stroke(0);
  strokeWeight(2);
  rect(30, 30, 840, 540);

  fill(0);
  textAlign(LEFT, CENTER);
  textSize(22);
  text("Legend  (press L to close)", 60, 60);
  textSize(14);

  // ----- Left column -----
  float x = 60;

  legendHeading("Mode = Shape", x, 100);
  legendShape("Swiftplay = Circle", "circle", x, 130);
  legendShape("Unrated = Triangle", "triangle", x, 165);
  legendShape("Ranked = Square", "square", x, 200);

  legendHeading("Agent = Colour of shape", x, 250);
  legendColour("Gekko = Green", color(0, 200, 0), x, 280);
  legendColour("Omen = Grey", color(128), x, 315);
  legendColour("Yoru = Blue", color(0, 0, 255), x, 350);
  legendColour("Phoenix = Orange", color(255, 140, 0), x, 385);

  legendHeading("Gun = Number of dots", x, 435);
  legendDots("Warden = 1 dot", 1, x, 465);
  legendDots("Phantom = 2 dots", 2, x, 495);
  legendDots("Vandal = 3 dots", 3, x, 525);

  // ----- Right column -----
  x = 480;

  legendHeading("Skin = Colour of dots", x, 100);
  legendColour("Xerofang = Red", color(255, 0, 0), x, 130);
  legendColour("Recon = Light blue", color(135, 206, 250), x, 165);
  legendColour("Base = Yellow", color(255, 255, 0), x, 200);
  legendColour("RGX = White", color(255), x, 235);
  legendColour("Ayakashi = Black", color(0), x, 270);

  legendHeading("Match = Outline", x, 330);
  legendOutline("Win = Dark outline", true, x, 360);
  legendOutline("Lose = No outline", false, x, 395);

  legendHeading("Close = Opacity", x, 445);
  legendOpacity("Yes = Solid (no fade)", 255, x, 475);
  legendOpacity("No = 50% faded", 127, x, 510);
}

void legendHeading(String label, float x, float y)
{
  fill(0);
  textSize(16);
  text(label, x, y);
  textSize(14);
}

void legendColour(String label, color c, float x, float y)
{
  fill(c);
  stroke(0);
  strokeWeight(1);
  rectMode(CENTER);
  rect(x + 15, y, 24, 24);
  fill(0);
  text(label, x + 40, y);
}

void legendShape(String label, String shape, float x, float y)
{
  fill(160);
  noStroke();
  rectMode(CENTER);
  if (shape.equals("circle"))
  {
    ellipse(x + 15, y, 26, 26);
  } else if (shape.equals("triangle"))
  {
    triangle(x + 15, y - 13, x + 2, y + 13, x + 28, y + 13);
  } else
  {
    rect(x + 15, y, 26, 26);
  }
  fill(0);
  text(label, x + 40, y);
}

void legendDots(String label, int n, float x, float y)
{
  fill(80);
  noStroke();
  for (int i = 0; i < n; i++)
  {
    ellipse(x + 8 + i * 14, y, 10, 10);
  }
  fill(0);
  text(label, x + 60, y);
}

void legendOutline(String label, boolean outline, float x, float y)
{
  fill(160);
  if (outline)
  {
    stroke(80);
    strokeWeight(5);
  } else
  {
    noStroke();
  }
  ellipse(x + 15, y, 26, 26);
  fill(0);
  text(label, x + 40, y);
}

void legendOpacity(String label, float opacity, float x, float y)
{
  fill(0, 0, 255, opacity);
  noStroke();
  ellipse(x + 15, y, 26, 26);
  fill(0);
  text(label, x + 40, y);
}
