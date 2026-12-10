class Cat {
  PVector position;
  PVector velocity;
  PVector acceleration;
  
  boolean onGround;
int jumps;
  
  //construct.
  Cat(){
    position = new PVector( 90,320);
    velocity = new PVector(0,0);
    acceleration  = new PVector(0,0.5);
    
    onGround = true;
    jumps=0;
  }
  
  //cat move
  void update() {
    velocity.add(acceleration);
    position.add(velocity);
    
    //stop the cat from falling below the ground
    if (position.y >=320) {
      position.y = 320;
      velocity.y =0;
      
      onGround = true;
      jumps=0;
    }
  }
   //allow cat jump twice 
   void jump(){
     if(jumps < 2){
       velocity.y = -10;
       onGround = false;
       jumps = jumps +1;
     }
   }
   
   //cat draw
   void display() {
     
     float x = position.x;
     float y = position.y;
     
     //animate the legs and tail
     float legs = sin(millis() * 0.015) * 5;
     float tail = sin (millis() * 0.005) *5;
     
     //stop running animation wen jump
     if(onGround == false){
       legs = 0;
     }
     //Tail
     stroke(35,32,45);
     strokeWeight(7);
     
     line(x-17,y-17,x-30, y-20);
     line(x-30, y-20, x-35, y-34+tail);
   
   noStroke();
   
   //body
   fill(35,32,45);
   ellipse(x,y-18,42,27);
   
   //back legs
   fill(25,23,33);
   ellipse(x-12+legs,y-5,12,10);
   
   //front
   ellipse(x+13-legs,y-5,12,10);
   
   //ears
   fill(35,32,45);
   
   triangle(x+5,y-36,x+5,y-56,x+19,y-42);
   triangle(x+20,y-42,x+34,y-56,x+34,y-35);
   
   //inside ears
   fill(155,100,135);
   triangle(x+8,y-40,x+8,y-49,x+15,y-42);
triangle(x+24,y-42,x+31,y-49,x+31,y-40) ;
    
    //head
    fill(35,32,45);
    ellipse(x+20,y-32,34,30);
    
    //eyes P
    fill(175,125,240);
    ellipse(x+13,y-34,8,11);
    ellipse(x+27,y-34,8,11);
    
    //ppupils
    fill(15,13,22);
    ellipse(x+14,y-34,3,8);
    ellipse(x+28,y-34,3,8);
    
    //eye reflect
    fill(255);
    ellipse(x+12,y-37,3,3);
    ellipse(x+26,y-37,3,3);
    
    //nose
    fill(220,145,175);
    triangle(x+17,y-27,x+23,y-27,x+20,y-24);
    
    //mouth
    stroke(130,110,135);
    strokeWeight(1);
    
    line(x+20,y-24,x+17,y-22);
    line(x+20,y-24,x+23,y-22);
    
    noStroke();
   }
}

    
