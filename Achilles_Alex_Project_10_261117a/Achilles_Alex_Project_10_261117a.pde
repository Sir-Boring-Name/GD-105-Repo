//Achilles Alex Team Up - 11/18/26 - Spaghetti and Circles and Dresses oh my!
int num = 5000, sequinGap = 8;
PVector circlesPos[] = new PVector[num];
color circColor[]= new color[num];
boolean dressCheck = false;
void dress (){
   if (key == 'd'){ //when 'd' is pressed, the circles form the shape of a dress and appear like shimmering sequins
   //for (int index=0;index<num;index++){
     int index = 0;
     do{
       circColor[index] = color(0,random(200,255),random(170,255));
       circlesPos[index] = new PVector(780+sequinGap+random(-4,4),950);
       sequinGap = sequinGap+8;
       index++;}
       while(index < 40);
     sequinGap = 0;
     do{
       circColor[index] = color(0,random(200,255),random(170,255));
       circlesPos[index] = new PVector(circlesPos[index-1].x,950-(sequinGap+random(-4,4))); //x position uses index - 1 to grab the information of the previously placed circle, rather than the circle that will be placed next (which already has a given random location from setup)
       sequinGap = sequinGap+8;
       index++;}
       while(index < 93); //bottom to hip
     sequinGap = 8;
     do{
       circColor[index] = color(0,random(200,255),random(170,255));
       circlesPos[index] = new PVector(circlesPos[index-1].x-(sequinGap+random(-4,4)),circlesPos[index-1].y-(sequinGap+random(-4,4))); //same deal with y position
       index++;}
       while(index<100); //mid low
     do{
       circColor[index] = color(0,random(200,255),random(170,255));
       circlesPos[index] = new PVector(circlesPos[index-1].x,circlesPos[index-1].y-(sequinGap+random(-4,4))); //I <3 PVectors
       index++;}
       while(index<106); //mid mid
     do{
       circColor[index] = color(0,random(200,255),random(170,255));
       circlesPos[index] = new PVector(circlesPos[index-1].x+(sequinGap+random(-4,4)),circlesPos[index-1].y-(sequinGap+random(-4,4)));
       index++;}
       while(index<112); //mid high
     do{
       circColor[index] = color(0,random(200,255),random(170,255));
       circlesPos[index] = new PVector(circlesPos[index-1].x,circlesPos[index-1].y-(sequinGap+random(-4,4)));
       index++;}
       while(index<124); //up to shoulder
     do{
       circColor[index] = color(0,random(200,255),random(170,255));
       circlesPos[index] = new PVector(circlesPos[index-1].x-(sequinGap+random(-4,4)),circlesPos[index-1].y);
       index++;}
       while(index<134); //right shoulder to the left
     do{
       circColor[index] = color(0,random(200,255),random(170,255));
       circlesPos[index] = new PVector(circlesPos[index-1].x,circlesPos[index-1].y+(sequinGap+random(-4,4)));
       index++;}
       while(index<148); //right shoulder down
     do{
       circColor[index] = color(0,random(200,255),random(170,255));
       circlesPos[index] = new PVector(circlesPos[index-1].x-(sequinGap+random(-4,4)),circlesPos[index-1].y);
       index++;}
       while(index<165); //chest
     do{
       circColor[index] = color(0,random(200,255),random(170,255));
       circlesPos[index] = new PVector(circlesPos[index-1].x,circlesPos[index-1].y-(sequinGap+random(-4,4)));
       index++;}
       while(index<178); //left shoulder up
     do{
       circColor[index] = color(0,random(200,255),random(170,255));
       circlesPos[index] = new PVector(circlesPos[index-1].x-(sequinGap+random(-4,4)),circlesPos[index-1].y);
       index++;}
       while(index<188); //left shoulder to the left
     do{
       circColor[index] = color(0,random(200,255),random(170,255));
       circlesPos[index] = new PVector(circlesPos[index-1].x,circlesPos[index-1].y+(sequinGap+random(-4,4)));
       index++;}
       while(index<200); //left shoulder down
     do{
       circColor[index] = color(0,random(200,255),random(170,255));
       circlesPos[index] = new PVector(circlesPos[index-1].x+(sequinGap+random(-4,4)),circlesPos[index-1].y+(sequinGap+random(-4,4)));
       index++;}
       while(index<206); //mid high
     do{
       circColor[index] = color(0,random(200,255),random(170,255));
       circlesPos[index] = new PVector(circlesPos[index-1].x,circlesPos[index-1].y+(sequinGap+random(-4,4)));
       index++;}
       while(index<212); //mid mid
     do{
       circColor[index] = color(0,random(200,255),random(170,255));
       circlesPos[index] = new PVector(circlesPos[index-1].x-(sequinGap+random(-4,4)),circlesPos[index-1].y+(sequinGap+random(-4,4)));
       index++;}
       while(index<218); //mid low
     do{
       circColor[index] = color(0,random(200,255),random(170,255));
       circlesPos[index] = new PVector(circlesPos[index-1].x,circlesPos[index-1].y+(sequinGap+random(-4,4))); 
       index++;}
       while(index<268); //bottom to hip
     do{
      circColor[index] = color(0,random(200,255),random(170,255));
      circlesPos[index] = new PVector(random(width * 0.42,width*0.58),random(height * 0.5, height * 0.95));
      index++;}
      while(index<3500);//filling in body
     do{
      circColor[index] = color(0,random(0,10),random(170,255));
      circlesPos[index] = new PVector(random(width * 0.42,width*0.455),random(height * 0.3, height * 0.39));
      index++;}
       while(index<4250);//filling in left shoulder
     do{
      circColor[index] = color(0,random(0,10),random(170,255));
      circlesPos[index] = new PVector(random(width * 0.54,width*0.575),random(height * 0.3, height * 0.39));
      index++;}
       while(index<5000);//filling in left shoulder
     dressCheck = true; //acts as a yes or no switch for other parts of the code
     }
}
void setup(){
  size(1880,1000);
  rectMode(CENTER);
  strokeWeight(8);
  background(255);
  colorMode(HSB); 
 
  frameRate(10);
    for (int index=0;index<num;index++){ // advances the position of the array using the variable "index" 
    circColor[index] = color(random(255),random(100,255),random(180,255)); //randomizes colors
    circlesPos[index] = new PVector(random(width),random(height)); // randomizes position
  }
}
void mousePressed(){ //when the mouse is pressed, the colors of the circles change
  if(key != 'r' && key != 'g' && key != 'b'){
    for (int index = 0; index < num; index++){ 
       circColor[index] = color(random(255),random(100,255),random(180,255));
    }
  }
}
void mouseDragged(){
  for (int index = 0; index < num; index++){
    if (key=='a'){ //'a' for all circles
        circlesPos[index].lerp(mouseX,mouseY,0,0.001);
      }
    if (key == 'r'){ //'r' for red
      if (circColor[index] >= color(0) && circColor[index] <= color(50,255,255)){ //red circles are attracted to the mouse, while green and blue stay still
        circlesPos[index].lerp(mouseX,mouseY,0,0.001);
    }
  }else if (key == 'g'){ //'g' for green
      if (circColor[index] >= color(40) && circColor[index] <= color(45,255,255)){ //green circles are attracted to the mouse, while red and blue stay still
        circlesPos[index].lerp(mouseX,mouseY,0,0.001);
      }
    }else if (key == 'b'){ //'b' for blue
      if (circColor[index] >= color(180)){ //blue circles are attracted to the mouse, while red and green stay still
        circlesPos[index].lerp(mouseX,mouseY,0,0.001);
      }
    }
  }
}
void draw() {
  background(255);
  if (keyPressed == true){
    dress(); //placed here so that the function won't run every cycle when it doesn't have a chance of being called on (when a key is pressed)
    if (key == 'u'){ //when 'u' is pressed, colors and positions of circles are reset
      for (int index=0;index<num;index++){
        circColor[index] = color(random(255),random(100,255),random(180,255));
        circlesPos[index] = new PVector(random(width),random(height));
      }
    }
  }
  for (int index = 0; index < num; index++){ //creates an x and y axis that represents the positions of each circle 
  
    fill(circColor[index]);
    if(dressCheck == false){
      stroke(circColor[index]); //if you don't access the "dress()" function, the stroke will be the same as the fill (by default the circle wil be a solid color)
    }
    circle(circlesPos[index].x,circlesPos[index].y,16);
    if(dressCheck == false){
      line(5,circlesPos[index].y,5,circlesPos[index].y);
      line(circlesPos[index].x,5,circlesPos[index].x,5);
    }else if(dressCheck == true){
      stroke(circColor[index]); //if the "dress()" function is activated, the stroke will be different from the fill, giving the circles the appearance of sequins. Order matters!
    }
  }
  if (keyPressed == true){ //PLEASE USE THIS SO IT DOESN'T TAKE 30 THOUSAND SCREENSHOTS
    if (key == 'p'){
      saveFrame("frames/output_####.png");
    } 
  }
}
