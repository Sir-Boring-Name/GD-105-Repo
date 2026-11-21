//Alexander Banievicz - 11/13/2026 - Project 9 Blank Canvas
float pen = 10;
int hue;
int saturation = 255;
int brightness = 255;
int priorSaturation;
int priorBrightness;
void setup(){
  size(1920,1400);
  background(255);
  colorMode(HSB);
  noStroke();
  frameRate(144); //runs smoothly on my monitor and MY monitor ONLY! (It'll be perfectly smooth on other screens)
}
void draw() {
  fill(hue,saturation,brightness);
}
void mouseClicked() {
  circle(mouseX, mouseY, pen);
  //fill(hue,saturation,brightness);
}
void mouseDragged() {
  circle(mouseX, mouseY, pen);
  //fill(hue,saturation,brightness);
}
void mouseWheel(MouseEvent event) {
  pen = constrain(pen,2,200) + event.getCount()*(-1); //setting the constaint to 0 would allow the pen size to go into the negatives. It wouldn't break anything though since the negative value would be the same as the previous positive value (1 to -1), but it's better to stop it before it gets to 0 anyways
  println(pen);
}
void keyPressed(KeyEvent event){
  if(key=='0'){       //red  -> keys 0 through 9 change the hue of the pen
    hue = 0;
  }else if(key=='1'){ //orange
    hue = 26;
  }else if(key=='2'){ //yellow
    hue = 38;
  }else if(key=='3'){ //light green
    hue = 60;
  }else if(key=='4'){ //green                    //christmas tree: 135 brightness
    hue = 80;
  }else if(key=='5'){ //cyan
    hue = 120;
  }else if(key=='6'){ //light blue
    hue = 150;
  }else if(key=='7'){ //blue/purple
    hue = 180;
  }else if(key=='8'){ //magenta
    hue = 220;
  }else if(key=='9'){ //pink red
    hue = 240;
  }else if(key == 'e'){ //erase mode
    if (saturation > 0 ){
      priorSaturation = saturation; //saves the last value of saturation before entering "erase mode"
    saturation = 0;
    } 
    if (brightness > 0 ){
      priorBrightness = brightness; //saves the last value of brightness before entering "erase mode"
    brightness = 255;
    }
  }
  else if( key == 'E'){ //ending erase mode
    saturation = priorSaturation; //resets saturation
    brightness = priorBrightness; //resets brightness
  }
  if (key== 'u'|| key =='w'){ //increases brightness
    brightness = constrain((brightness + 15),0,255);
    println("brightness: " +  brightness);
  }
  else if (key == 'd' || key == 's'){ //decreases brightnesss
    brightness = constrain(brightness - 15,0,255);
    println("brightness: " + brightness);
  }
  if (key== '='|| key =='+'|| key =='>' || key =='.'){ //increases saturation
    saturation = constrain((saturation + 15),0,255);
    println("saturation: " + saturation);
  }
  else if (key == '-' || key == '_' || key =='<' || key ==','){ //decreases saturation
    saturation = constrain(saturation - 15,0,255);
    println("saturation: " + saturation);
  }
  if (key == 'p'){
    saveFrame("frames/output_####.png");
  }
 }
//void keyPressed() {
//  if (key == CODED) {
//    if (keyCode == UP){
//      brightness = brightness + 20;
//    }
//    if (keyCode == DOWN){
//      brightness = brightness - 20;
//    }
//  }
//} //special keys didn't work for some reason
