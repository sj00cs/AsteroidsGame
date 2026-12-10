class Spaceship extends Floater
{
  private int flameTimer;

  public Spaceship()
  {
    corners = 5;
    xCorners = new int[] {18, 8, -12, -12, 8};
    yCorners = new int[] {0, -5, -5, 5, 5};
    myColor = color(245);
    myCenterX = 250;
    myCenterY = 250;
    myXspeed = 0;
    myYspeed = 0;
    myPointDirection = 0;
    flameTimer = 0;
  }

  public void accelerate(double dAmount)
  {
    super.accelerate(dAmount);
    flameTimer = 6;
  }

  public double getX()
  {
    return myCenterX;
  }

  public double getY()
  {
    return myCenterY;
  }

  public double getXspeed()
  {
    return myXspeed;
  }

  public double getYspeed()
  {
    return myYspeed;
  }

  public double getPointDirection()
  {
    return myPointDirection;
  }

  public void hyperspace()
  {
    myXspeed = 0;
    myYspeed = 0;
    myCenterX = (int)(Math.random() * width);
    myCenterY = (int)(Math.random() * height);
    myPointDirection = (int)(Math.random() * 360);
    flameTimer = 0;
  }

 
public void show()
{
  float dRadians = (float)(myPointDirection * (Math.PI / 180));
  translate((float)myCenterX, (float)myCenterY);
  rotate(dRadians);

  // Engine flames
  if (flameTimer > 0)
  {
    float len = (float)(Math.random() * 10);

    noStroke();

    // Outer orange flame
    fill(255, 80, 20);
    triangle(-15, -5, -32 - len, 0, -15, 5);

    // Inner yellow flame
    fill(255, 200, 20);
    triangle(-15, -3, -25 - len / 2, 0, -15, 3);

    // White hot center
    fill(255, 255, 220);
    triangle(-15, -1.5, -20, 0, -15, 1.5);

    flameTimer--;
  }

  // Wings - dark purple
  stroke(130, 50, 220);
  strokeWeight(1.5);
  fill(65, 25, 120);
  quad(2, -6, -6, -16, -17, -16, -10, -6);
  quad(2, 6, -6, 16, -17, 16, -10, 6);

  // Main spaceship body
  stroke(30, 220, 255);
  strokeWeight(1.5);
  fill(35, 35, 65);

  beginShape();
  vertex(-15, -6);
  vertex(5, -8);
  vertex(15, -4);
  vertex(23, 0);
  vertex(15, 4);
  vertex(5, 8);
  vertex(-15, 6);
  endShape(CLOSE);

  // Neon cyan nose
  noStroke();
  fill(0, 220, 255);
  triangle(15, -4, 23, 0, 15, 4);

  // Side armor
  fill(150, 50, 255);
  rect(-9, -6, 3, 12);

  // Cockpit outline
  stroke(0, 255, 255);
  strokeWeight(1.5);
  fill(0, 100, 180);
  ellipse(5, 0, 9, 9);

  // Cockpit reflection
  noStroke();
  fill(180, 255, 255);
  ellipse(3, -2, 3, 3);

  // Neon wing lights
  fill(0, 255, 220);
  ellipse(-7, -12, 3, 3);
  ellipse(-7, 12, 3, 3);

  // Restore original coordinates
  rotate(-1 * dRadians);
  translate(-1 * (float)myCenterX, -1 * (float)myCenterY);
}

}
