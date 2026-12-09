ArrayList<Entry> entries = new ArrayList<Entry>();
int page = 0;
int perPage = 25;
boolean showLegend = false;

String[] agentNames = {"Gekko", "Omen", "Yoru", "Phoenix"};
String[] agentWords = {"Green", "Grey", "Blue", "Orange"};            
color[]  agentCols  = {#00C800, #808080, #0000FF, #FF8C00};

String[] skinNames  = {"Xerofang", "Recon", "Base", "RGX", "Ayakashi"};
String[] skinWords  = {"Red", "Light blue", "Yellow", "White", "Black"};
color[]  skinCols   = {#FF0000, #87CEFA, #FFFF00, #FFFFFF, #000000};

void setup()
{
  size(900, 600);
  rectMode(CENTER);   
  Table table = loadTable("Data Collection.csv", "header");

  for (int i = 0; i < table.getRowCount(); i++)
  {
    TableRow row = table.getRow(i);
    int spot = i % perPage;
    float cx = 90 + (spot % 5) * 180;
    float cy = 100 + (spot / 5) * 110;

    entries.add(new Entry(cx, cy,
      row.getString("Mode"), row.getString("Agent"), row.getString("Gun (mained)"),
      row.getString("Skin"), row.getString("Match"), row.getString("Close")));
  }
}

void draw()
{
  background(255);
  fill(0);
  textSize(16);
  textAlign(LEFT, CENTER);
  int totalPages = 4;
  text("Valorant Data - Page " + (page + 1) + " of " + totalPages + "   (SPACE = next page, L = legend)", 10, 20);

  for (int i = page * perPage; i < min((page + 1) * perPage, entries.size()); i++)
  {
    entries.get(i).display();
  }

  if (showLegend) drawLegend();
}

void keyPressed()
{
  if (key == 'l' || key == 'L') showLegend = !showLegend;

  if (key == ' ')
  {
    page++;
    if (page * perPage >= entries.size()) page = 0;   
  }
}

color findColour(String name, String[] names, color[] cols, color fallback)
{
  for (int i = 0; i < names.length; i++)
  {
    if (name.equals(names[i])) return cols[i];
  }
  return fallback;
}

void drawLegend()
{
  fill(255, 245);
  stroke(0);
  strokeWeight(2);
  rect(450, 300, 840, 540);

  fill(0);
  textSize(22);
  text("Legend  (press L to close)", 60, 60);
  textSize(14);

  float x = 60;

  heading("Mode = Shape", x, 100);
  String[] modes = {"Swiftplay = Circle", "Unrated = Triangle", "Ranked = Square"};
  for (int i = 0; i < 3; i++)
  {
    float y = 130 + i * 35;
    fill(160);
    noStroke();
    if (i == 0) ellipse(x + 15, y, 26, 26);
    if (i == 1) triangle(x + 15, y - 13, x + 2, y + 13, x + 28, y + 13);
    if (i == 2) rect(x + 15, y, 26, 26);
    label(modes[i], x + 40, y);
  }

  heading("Agent = Colour of shape", x, 250);
  for (int i = 0; i < agentNames.length; i++)
  {
    colourRow(agentNames[i] + " = " + agentWords[i], agentCols[i], x, 280 + i * 35);
  }

  heading("Gun = Number of dots", x, 435);
  String[] guns = {"Warden = 1 dot", "Phantom = 2 dots", "Vandal = 3 dots"};
  for (int i = 0; i < 3; i++)
  {
    float y = 465 + i * 30;
    fill(80);
    noStroke();
    for (int j = 0; j <= i; j++)
    {
      ellipse(x + 8 + j * 14, y, 10, 10);
    }
    label(guns[i], x + 60, y);
  }

  x = 480;

  heading("Skin = Colour of dots", x, 100);
  for (int i = 0; i < skinNames.length; i++)
  {
    colourRow(skinNames[i] + " = " + skinWords[i], skinCols[i], x, 130 + i * 35);
  }

  heading("Match = Outline", x, 330);
  String[] matches = {"Win = Dark outline", "Lose = No outline"};
  for (int i = 0; i < 2; i++)
  {
    float y = 360 + i * 35;
    fill(160);
    if (i == 0)
    {
      stroke(80);
      strokeWeight(5);
    }
    else
    {
      noStroke();
    }
    ellipse(x + 15, y, 26, 26);
    label(matches[i], x + 40, y);
  }

  heading("Close = Opacity", x, 445);
  String[] closes = {"Yes = Solid (no fade)", "No = 50% faded"};
  float[] opacities = {255, 127};
  for (int i = 0; i < 2; i++)
  {
    float y = 475 + i * 35;
    fill(0, 0, 255, opacities[i]);
    noStroke();
    ellipse(x + 15, y, 26, 26);
    label(closes[i], x + 40, y);
  }
}

void heading(String words, float x, float y)
{
  fill(0);
  textSize(16);
  text(words, x, y);
  textSize(14);
}

void label(String words, float x, float y)
{
  fill(0);
  text(words, x, y);
}

void colourRow(String words, color c, float x, float y)
{
  fill(c);
  stroke(0);
  strokeWeight(1);
  rect(x + 15, y, 24, 24);
  label(words, x + 40, y);
}
