class Obstacle {
  PVector position;
  PVector velocity;
  int type;
  boolean passed = false;
  
  //construct
  Obstacle(){
    position = new PVector(450,320);
    velocity = new PVector(-3,0);
    
    //choose randome obstacle type
    type = int(random(0,2));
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
   if(type == 0){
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
   
   }else{
     //tree stump
     fill(121,86,73);
     rect(x-28,y-75,56,75);
     
     //bark details
     stroke(83,61,60);
     strokeWeight(4);
     line(x-19,y-65,x-19,y-15);
     line(x-7,y-60,x-7,y-35);
     line(x+15,y-65,x+15,y-12);
     
     //top of stump
     noStroke();
     fill(194,154,117);
     ellipse(x,y-75,56,20);
     
     //tree rings
     noFill();
     stroke(150,112,80);
     strokeWeight(2);
     ellipse(x,y-75,40,14);
     ellipse(x,y-75,20,7);
     
     //Moss
     noStroke();
     fill(131,163,108);
     ellipse(x-21,y-70,22,12);
     ellipse(x-25,y-61,10,18);
     ellipse(x+20,y-70,20,12);
   }
 }
 //check collision between cat and obstacle
 boolean collision(Cat cat){
   float obstacleWidth = 23;
   float obstacleHeight = 37;
   
   //tree stump size
   if (type == 1){
     obstacleWidth = 28;
     obstacleHeight = 85;
   }
   if (cat.position.x+30> position.x - obstacleWidth && cat.position.x -20 < position.x + obstacleWidth && cat.position.y > position.y - obstacleHeight && cat.position.y - 45 < position.y){
     return true;
   }
   return false;
 }
}
