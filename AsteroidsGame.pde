Star[]solvent = new Star[200];
Spaceship fly = new Spaceship();
boolean press = false;
ArrayList <Asteroid> petals = new ArrayList <Asteroid>();
ArrayList <Bullet> pollen = new ArrayList <Bullet>();

public void setup () 
{
  size(800,800);
  for(int i = 0; i < solvent.length; i++)
    solvent[i] = new Star();
  for(int i = 0; i < 10; i++)
    petals.add(new Asteroid());
}

public void draw() 
{
  background(0);
  //stars
  for(int i = 0; i < solvent.length; i++)
    solvent[i].show();
  //spaceship
  fly.show();
  if (press == true){
    fly.move();
  }
  //asteroids
  for(int i = petals.size()-1; i >= 0; i--){
    petals.get(i).show();
    petals.get(i).move();
    if(dist((float)petals.get(i).getX(), (float)petals.get(i).getY(), (float)fly.getX(), (float)fly.getY())<10){
      petals.remove(i);
      break;
    }
    for(int j = 0; j < pollen.size(); j++){
      if(dist((float)petals.get(i).getX(), (float)petals.get(i).getY(), (float)pollen.get(j).getX(), (float)pollen.get(j).getY())<10){
        petals.remove(i);
        pollen.remove(j);
        j--;
        break;
      }
    }
  }
  //bullets
  for(int i = 0; i < pollen.size(); i++){
    pollen.get(i).show();
    pollen.get(i).move();
  }
}

public void keyPressed(){
  if(key == 'w'){
    press = true;
    fly.move();
    fly.accelerate(2.5);
  }
  if(key == 'd'){
    fly.turn(15);
  }
  if(key == 'a'){
    fly.turn(345);
  }
  if(key == 's'){
    fly.reset(); 
  }
  if(key == ' '){
    pollen.add(new Bullet(fly));
    pollen.get(pollen.size()-1).accelerate(6.0);
  }
}
