Cat cat;

ArrayList<Obstacle> obstacles;
int lastObstacle = 0;
int obstacleInterval = 1800;

//player score
int score= 0;
//Game state 
//0 = playing, 1= lost, 2= won
int gameState=0; 

//Background and movement
float mountainX = 0;
float backTreeX = 0;
float middleTreeX =0;
float frontTreeX =0;
float bushX = 0;
float groundX =0;

void setup() {
  size(400,400);
  noStroke();
  
  cat = new Cat();
  obstacles = new ArrayList<Obstacle>();
}

void draw() {
drawSky();
drawMountains();
drawForest();
drawGround();
drawPlants();

moveBackground();


//update and display cat
cat.update();
cat.display();

//create obstacles random
if(millis() - lastObstacle >= obstacleInterval){
  obstacles.add(new Obstacle());
  
  lastObstacle=millis();
  obstacleInterval = int (random(1600,3000));
}
//update and display obstacle
for(int i = obstacles.size()-1; i >=0; i--) {
  Obstacle obstacle = obstacles.get(i);
  
  obstacle.update();
  obstacle.display();
  
  //stop the game if the cat hits the object
  if(obstacle.collision(cat)){
   gameState=1;
   break;
  }
  //add one point when passing an obstacle
  if(obstacle.position.x+28 < cat.position.x -20 && obstacle.passed == false){
    score = score +1;
    obstacle.passed = true;
  }
  //remove obstacle outise screan
  if(obstacle.position.x < -50){
    obstacles.remove(i);
  }
}

//Win the game when reaching 20 points
if(score >=20 && gameState==0){
  gameState=2;
}

//display score
fill(255,240,210);
textSize(18);
text("SCORE: " + score + "/20",15,30);

//display final result
if(gameState !=0){
  noStroke();
  fill(0,0,0,180);
  rect(0,0,400,400);
  
  String message = "";
  if(gameState ==1){
    message = "GAME OVER\nLeft click to restart";
    drawRestartIcon();
  }
  if (gameState == 2){
    message = "YOU WIN!\nLeft click to restart";
    drawTrophy();
  }
  fill(255,240,210);
  textSize(22);
  textAlign(CENTER, CENTER);
  text(message,200,120);
  textAlign(LEFT,BASELINE);
  
  noLoop();
  
}
}
//BACKGROUND MOVEMENT

void moveBackground(){
  //move each layer a different speed
  
  mountainX=mountainX -0.2;
  backTreeX=backTreeX -0.5;
  middleTreeX=middleTreeX -1;
  frontTreeX=frontTreeX -2;
  bushX=bushX -2;
  groundX=groundX -3;
  
  //Reset each layer
  if (mountainX <= -400) {
    mountainX=0;
  }
  
  if(backTreeX <= -45) {
    backTreeX = 0;
  }
  
  if(middleTreeX <= -400){
    middleTreeX =0;
  }
  
  if (frontTreeX <= -400){
    frontTreeX =0;
  }
  
  if (bushX <= -35) {
    bushX =0;
  }
  
  if(groundX <= -1260) {
    groundX =0;
  }
}

//Sky and Sun
void drawSky(){
  //skygradient
  strokeWeight(1);
  
  for(int y=0; y < height; y++) {
    float r = map(y,0, height, 105, 255);
    float g = map(y,0, height, 100, 220);
    float b = map(y,0, height, 160, 170);
    
    stroke(r,g,b);
    line(0,y,width, y);
  }
  
  noStroke();
  
  //sunlight
  fill(255,255,170,30);
  ellipse(285,105,150,150);
  ellipse(285,105,120,120);
  ellipse(285,105,95,95);
  
  //sun
  fill(255,237,190);
  ellipse(285,105,65,65);
  
  //clouds
  fill(255,240,230,100);
  ellipse(65,70,85,20);
  ellipse(90,63,60,25);
  ellipse(345,150,100,20);
}

//Mountains
void drawMountains(){
  for (int i = -1; i <=2; i++){
    float x= mountainX + i*400;
    
 //mountains in the back
 fill(135,145,180);
 triangle(x - 90, 320, x + 70, 115, x +230, 320);
 triangle(x+100, 320, x+255, 130, x+410, 320);
 triangle( x+250, 320, x+390, 160, x+520, 320);
  }
  
  //mountains in front
  for(int i = -1; i <= 2; i++){
    float x = mountainX + i*400;
    
  fill(122,145,153);
  
  triangle(X -60, 320, x+115, 180, x+270, 320);
  triangle(X+170, 320, x+330, 190, x+490, 320);
  }
}

//forest
void drawForest(){
  //trees on the back
  
  for(int x=-90; x<540; x+=45){
    drawTree(x+backTreeX, 320, 145, color(105,139,139));
  }
  
  //trees in the middle
 for(int i= -1; i<=2; i++) {
   
   float x = middleTreeX + i *400;
   
   drawTree(x+15, 325, 200, color(73,120,112));
   drawTree(x+100,325, 170, color(73, 120,112));
   drawTree(x+190,325 ,210, color(73,170,112));
   drawTree(x+280,325, 165, color(73,120, 112));
   drawTree(x+380,325, 230, color(73,120,112));
 }
 
 //trees n the front
 for (int i =-1; i<=2; i++){
 
 float x = frontTreeX + i*400;
 
 drawTree(x+35, 330,280, color(37,79,75));
 drawTree(x+145,330,230, color(44,91,80));
 drawTree(x+355,330,290, color(37,79,75));
}

//bushes
 for (int x=-70; x<500; x+=35){
    fill(48,100,78);
    ellipse(x+bushX, 310, 65, 45);
    
    fill(67,125,89);
    ellipse(x+bushX+10, 320,50,30);
 }
}

//tree design
void drawTree(float x, float y, float h, color c){
  //trunks
  float trunkWidth = h*0.08;
  float trunkHeight = h*0.65;
  
  fill(83,67,75);
  
  rect(x-trunkWidth/2, y-trunkHeight, trunkWidth, trunkHeight);
  
  //leaves
  fill(c);
  triangle(x, y-h, x-h*0.20, y-h*0.55, x+h*0.20, y-h*0.55);
  triangle(x, y-h*0.80, x-h*0.25, y-h*0.35, x+h*0.25, y-h*0.35);
  triangle(x,  y-h*0.60, x-h*0.30, y-h*0.15, x +h*0.30, y-h*0.15);
}

//Ground
void drawGround(){
  
  //dark
  fill(65,49,65);
  rect(0,330,400,70);
  
  //upper soil
  fill(103,77,83);
  rect(0,330,400,25);
  
  //grass
  fill(75,139,88);
  rect(0,320,400,15);
  
  fill(111,168,101);
  rect(0,320,400,5);
  
  //movment grass
  for (int x=-12; x<1700; x+=12){
    fill(75,139,88);
    ellipse(x+groundX, 333, 15,12);
  }
  
  //movmenr of stones
  for(int x=-30; x<1700; x+=45){
    fill(135,105,110);
    ellipse(x+groundX, 350, 9, 5);
    
   fill(90, 70, 85);
   ellipse(x+groundX +15, 380, 15, 7);
  }
}

//Plants and fireflies
void drawPlants(){
  
//moving plants
for(int i=-1; i<=4; i++){
  
  float x=groundX +i*420;
  
  drawFlower(x+25, 317, color(210,160,230));
  drawFlower(x+115, 318, color(255,205,130));
  drawFlower(x+235, 317, color (210, 160, 230));
  drawFlower(x+375, 318, color(255,190,205));
}

//moving grass
stroke(120,180,110);
strokeWeight(2);

for(int x=-25; x<1700; x+=35){
  float grassX = x + groundX;
  
  line(grassX, 320, grassX -4, 311);
  line(grassX, 320, grassX +4, 308);
  line(grassX, 320, grassX +8, 315);
  
} 
noStroke();

//Firelies
drawFirefly(60,190,0);
drawFirefly(180,130,30);
drawFirefly(310,220,60);
drawFirefly(250,260,90);
drawFirefly(90,265,120);

}

//fower design
void drawFlower(float x, float y, color c){
 
  //stem
  stroke(80,130,75);
  strokeWeight(2);
  
  line(x,y,x,y-12);
  noStroke();
  
  //petals
  fill(c);
  
  ellipse(x-4, y-12, 7, 7);
  ellipse(x+4, y-12, 7, 7);
  ellipse(x, y-16, 7, 7);
  ellipse(x, y-8, 7, 7);
  
  //center flower
  fill(255,255,140);
  ellipse(x,y-12,5,5);
}

//Firefly design
void drawFirefly(float x, float y, float offset){
  
  //brightness
  float light = sin(millis()*0.0024+offset);
  float glow= map(light, -1,1,0,80);
  float brightness= map(light, -1,1,20,255);
  
  noStroke();
  
  //outerglow 
  fill(255,235,170, glow);
  ellipse(x, y, 16, 16);
  
  //inner glow
  fill(255,235,170, glow);
  ellipse(x, y, 10, 10);
  
  //center firefflu
  fill(255,245,190, brightness);
  ellipse(x,y,4,4);
}

//make cat jumo
void keyPressed(){
  if(key == ' ' && gameState ==0){
    cat.jump();
  }
}
  void drawRestartIcon(){
    //purple glow 
    noStroke();
    fill(190,150,240,25);
    ellipse(200,250,120,120);
    
    fill(190,140,240,45);
    ellipse(200,250,100,100);
    
    
    //arrow to restart 
    noFill();
    stroke(213,180,239);
    strokeWeight(7);
    arc(200,250,65,65,0,PI+HALF_PI);
    
    //Arrow head
    noStroke();
    fill(213,180,239);
    triangle(188,205,188,230,215,218);
    
  }

//throphy
void drawTrophy(){
  //glow
  noStroke();
  fill(255,210,80,20);
  ellipse(200,250,180,180);
  
  fill(255,210,80,35);
  ellipse(200,250,140,140);
  
  //handles
  noFill();
  stroke(230,175,65);
  strokeWeight(7);
  ellipse(160,225,40,45);
  ellipse(240,225,40,45);
  
  //trophy cup
  noStroke();
  fill(245,195,90);
  rect(160,195,80,40);
  ellipse(200,235,80,55);
  
  //golden reflection 
  fill(255,230,160);
  rect(170,200,10,35);
  ellipse(180,240,12,20);
  
  //trophy stand
  fill(220,160,60);
  rect(192,255,16,35);
  
  //troby base
  fill(245,195,90);
  rect(175, 285,50,10); 
  
  fill(180,120,50);
  rect(165,295,70,12);
  
  //magical sparkles 
  stroke(255,235,160);
  strokeWeight(2);
  
  line(135,190,135,210);
  line(125,200,145,200);
  
  line(270,210,270,230);
  line(260, 220, 280,220);
  
  line(255,275,255,289);
  line(248,282,262,282);
  
  noStroke();

}
 //restartr the game with left click
 void mousePressed(){
   if(gameState != 0 && mouseButton == LEFT){
    
     //reset and cat obstacles
     
    cat = new Cat();
    obstacles.clear();
    
    //reset score and game state
    score = 0;
    gameState=0;
    
    //reset obstacle timer
    lastObstacle = millis();
    obstacleInterval = 1800;
    
    //reset background positions
    mountainX = 0;
    backTreeX = 0;
    middleTreeX = 0;
    frontTreeX = 0;
    bushX = 0; 
    groundX = 0;
    
    //Resume tthe game
    loop();
   }
 }
  
  
