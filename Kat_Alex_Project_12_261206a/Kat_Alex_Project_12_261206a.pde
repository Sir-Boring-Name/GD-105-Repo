//Alexander Banievicz - Kat H-M - 12/6/2026 Project 12 - bob ross standing next to canvas but you can only shoot ink/paint onto canvas

int num = 5000, paintFill;
PImage bobRoss,bobert;
boolean bobCheck = false;
String bobSayings[] = new String[8];
String bobsays = "";
PVector rossPos = new PVector (50,50);
Paint[] paint;

void setup(){
  size(1900,1000);
  background(255);
  colorMode(HSB);
  bobRoss = loadImage("bobross.png");
  bobert = loadImage ("bob-ross.png");
  paint = new Paint[5000];
  
  bobSayings[0] = "its ok, its just a happy little accident";
  bobSayings[1] = "woah there!";
  bobSayings[2] = "gee willikers";
  bobSayings[3] = "golly, carful where you fling that paint!";
  bobSayings[4] = "carful, you're gonna make your canvas jealous!";
  bobSayings[5] = "you really are beating the devil out of that paintbrush!";
  bobSayings[6] = "why dont you paint some happy little trees instead?";
  bobSayings[7] = "try some yellow ochre next";

  for (int index = 0; index < paint.length; index++){
    paint[index] = new Paint();
  }
}

void draw(){
  //background(255);
  fill(paintFill,255,255);
  if (bobCheck == false){
  stroke(#ffffff);
  strokeWeight(70);
  line(670,900,1420,900);
  strokeWeight(490);
  line(200,0,200,1000);
  strokeWeight(10);
  stroke(#000000);
  image(bobRoss,rossPos.x,rossPos.y,bobRoss.width*0.45,bobRoss.height*0.45);
  }
  else {  //fill(0);
     textSize(35);
  stroke(#ffffff);
  strokeWeight(70);
  line(670,900,1420,900); //covers bob quote with line. Reason we used line is to not mess with the paint fill.
  strokeWeight(490);
  line(200,0,200,1000); 
  strokeWeight(10);
  stroke(#000000);
  text(bobsays,650,900);
  image(bobert,rossPos.x-325,rossPos.y-40,bobert.width*1.15,bobert.height*1.15);}
  //canvas
  strokeWeight(5);
  line(500,50,1650,50);//#political processing, bureaucratic bob ross 
  line(500,50,500,800);//the pp and the bbr
  line(500,800,1650,800);
  line(1650,800,1650,800);
  //canvas holder
  line(1650,800,1650,50);
  line(975,25,1175,25);
  line(975,25,960,50);
  line(1175,25,1190,50);
  //back bar 
  line(1095,25,1095,10); 
  line(1055,10,1055,25);
  line(1095,10,1075,5);
  line(1075,5,1055,10); 
  //bottom canvas holder
  line(475,800,1675,800); 
  line(475,830,1675,830); 
  line(475,800,470,815); 
  line(475,830,470,815);
  line(1675,800,1680,815); 
  line(1675,830,1680,815); 
  //leg1
  line(650,830,620,925); 
  line(625,830,595,925); 
  line(620,925,605,935); 
  line(595,925,605,935); 
  //leg2
  line(1525,830,1555,925);
  line(1500,830,1530,925);
  line(1530,925,1545,935); 
  line(1555,925,1545,935);
  //for (int index = 0; index < paint.length; index++){
  //  paint[index].update();
  //}
  if (keyPressed == true){ //PLEASE USE THIS SO IT DOESN'T TAKE 30 THOUSAND SCREENSHOTS
    if (key == 'p'){
      saveFrame("frames/output_####.png");
    } 
  }
}

void keyPressed(KeyEvent event){
  switch(key){ //changes the hue of the paint
    case '1':
    paintFill = 0;
    break;
    case '2':
    paintFill = 26;
    break;
    case '3':
    paintFill = 38;
    break;
    case '4':
    paintFill = 60;
    break;
    case '5':
    paintFill = 80;
    break;
    case '6':
    paintFill = 120;
    break;
    case '7':
    paintFill = 150;
    break;
    case '8':
    paintFill = 180;
    break;
    case '9':
    paintFill = 220;
    break;
    case '0':
    paintFill = 240;
    println("9");
    break; 
  }
}

  void mousePressed(){


    for(int index = 0; index < paint.length; index++){
      paint[index].spawn();
      if(mouseX < 250){ //if you touch bob (mouse click on that bob) he gets happy and jumps with joy
        bobCheck = true;  //jumping boy
        int randombobquote = int (random(bobSayings.length)); // says a random quote (gives some much needed encouragement)
        bobsays = bobSayings[randombobquote];
      }else{bobCheck = false;} //default, clicking anywhere else on the screen has Bob Ross standing.
    }
  }
