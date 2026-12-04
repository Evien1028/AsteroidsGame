class Bullet extends Floater
{
  public Bullet(Spaceship ship){
    myCenterX = ship.getX();
    myCenterY = ship.getY();
    myXspeed = ship.getSpeedX();
    myYspeed = ship.getSpeedY();
    myPointDirection = ship.getPD();
  }
  
  public void show(){
    noStroke();
    fill(252, 208, 104);
    ellipse((float)myCenterX, (float)myCenterY,8,8);
  }
  
  public double getX(){
    return myCenterX;
  }
  public double getY(){
    return myCenterY;
  }
  
  public void move ()   //move the floater in the current direction of travel
  {      
    myCenterX += myXspeed;    
    myCenterY += myYspeed;
  }
}
