class Cat {
  PVector position;
  PVector velocity;
  PVector acceleration;
  
  boolean onGround;

  
  //construct.
  Cat(){
    position = new PVector( 90,320);
    velocity = new PVector(0,0);
    acceleration  = new PVector(0.,0.5);
    
    onGround = true;
  }
  
  //cat move
  void update() {
    velocity.add(velocity);
    
    //stop the cat from falling below the ground
    if (position.y >=320){
      psition.y = 320;
      velocity.y =0;
      
      onGroumd = true
    }
  }
   //make the cat jump when it is on the ground
   void jump() {
     if (onGround == true){
       velocity.y =-10;
       onGround = false;
     } 
   }
   
   
    
