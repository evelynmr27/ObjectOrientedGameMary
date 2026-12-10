class Obstacle {
  PVector position;
  PVector velocity;
  
  //construct
  Obstacle(){
    position = new PVector(450,320);
    velocity = new PVector(-3,0);
  }
  
  //move the obstacle
  void update(){
position.add(velocity);
  }
 
 //mushroom 
 void display(){
   float x = position.x;
   float y = position.y;
   
   noStroke();
   
   //stem
   fill(196,177,208);
   ellipse(x,y-12,10,24);
   
   //mushrom cap
   fill(150,115,181);
   ellipse(x,y-25,46,24);
   
   //soft highlight
   fill(224,181,250,80);
   ellipse(x-5,y-30,26,8);
   
   //magical spot
   fill(224,181,250);
   ellipse(x-12,y-26,6,6);
   ellipse(x+3,y-31,8,8);
   ellipse(x+13,y-24,5,5);
   ellipse(x-2,y-20,4,4);
 }
}
