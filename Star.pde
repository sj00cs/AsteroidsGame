class Star

{

  private int myX, myY, mySize;



  public Star()

  {

    myX = (int)(Math.random() * width);

    myY = (int)(Math.random() * height);

    mySize = (int)(Math.random() * 3) + 1;

  }



  public void show()

  {

    noStroke();

    fill(255);

    ellipse(myX, myY, mySize, mySize);

  }

}
