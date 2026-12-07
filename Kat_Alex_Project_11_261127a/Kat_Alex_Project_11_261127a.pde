//Alexander Banievicz - Kat H-M  - 11/27/2026 - Project 11 

//car moving around circuit, when you press shift it displays a vroom from the car and goes faster for half a second.
int num = 100,frames,index;
PImage treadMark;
PVector Tread[] = new PVector[num];
PVector carPos,treadPos,exhaust,p1,p2,p3,p3_5,p4,p5,p6,p7,p8,p9,p10,p11,p12,p13,p14,p15,p16,p17,p18,p19,p20,p21,p22,p23,p24,p25,p26;
enum Position{
  p1,p2,p3,p3_5,p4,p5,p6,p7,p8,p9,p10,p11,p12,p13,p14,p15,p16,p17,p18,p19,p20,p21,p22,p23,p24,p25,p26; //finish this part
}
void setup(){
  size(1900,1000);
  textAlign(CENTER,CENTER);
  rectMode(CENTER);
  imageMode(CENTER);
  carPos = new PVector();
  exhaust = new PVector(carPos.x-50,carPos.y);
  p1 = new PVector(200,200);
  p2 = new PVector(1535,200);
  p3 = new PVector(1580,235);
  p3_5 = new PVector(1610,270);
  p4 = new PVector(1605,300);
  p5 = new PVector(1580,365);
  p6 = new PVector(1535,390);
  p7 = new PVector (1500,400);
  p8 = new PVector (400,400);//4
  p9 = new PVector (265,410);//3
  p10 = new PVector (220,435);//2
  p11 = new PVector (195,470);//1
  p12 = new PVector (190,500);//apex
  p13 = new PVector (195,530);//1
  p14 = new PVector (220,565);//2
  p15 = new PVector (265,590);//3
  p16 = new PVector (400,600);//4
  p17 = new PVector (1500,600);
  p18 = new PVector (1535,610);
  p19 = new PVector (1580,635);
  p20 = new PVector (1605,670);
  p21 = new PVector (1610,700);//apex
  p22 = new PVector (1605,730);
  p23 = new PVector (1580,765);
  p24 = new PVector (1535,790);
  p25 = new PVector (1500,800);
  p26 = new PVector (-200,800);
  carPos = p1;
  treadPos = new PVector(carPos.x,carPos.y);
  treadMark = loadImage("tread pattern.png");
}

void draw(){
  background(255);
  fill(230);
  textSize(82);  
  translate(1800,500);
  rotate(TAU*0.25);
  text("Press 'shift' for surprise ;)",0,0);
  resetMatrix();
  noFill();
  //track
  stroke(#D3D3D3);
  strokeWeight(100);
  line (0,200,1500,200);
  bezier(1500, 200,  1650, 200,  1650, 400,  1500, 400);
  line (1500,400,300,400);
  bezier(300, 400,  150, 400,  150, 600,  300, 600);
  line (300,600,1500,600);
  bezier(1500, 600,  1650, 600,  1650, 800,  1500, 800);
  line (1500,800,0,800);
  //Tire Tread
  frames = (frameCount%48)+1; //simplifies any code that relies on frameCount to use the variable "frames"
  //while (frames == frames%2){
  //  treadPos = carPos;
  //  Tread[index] = new PVector (carPos.x,carPos.y);
    
  //  image(treadMark,treadPos.x,treadPos.y+25,treadMark.width*0.05,treadMark.height*0.05);
  //  image(treadMark,treadPos.x,treadPos.y-25,treadMark.width*0.05,treadMark.height*0.05);    
  //  index = (index%99)+1;
  //}
  //if (frames == 48){ //every 2 seconds, tread markings appear underneath the car

  //}
  //CAR
  strokeWeight(0);
  textSize(100);
  fill(#CA5CA5); //CAR BODY
  ellipse (carPos.x,carPos.y,250,150);//code was broken here due to a foolish action (carPos.x,carPos.x)
  fill(#A04782); // CAR STRIPE
  rect(carPos.x,carPos.y,250,50,50);
  fill (#FFFFFF);
  text ("CAR",carPos.x,carPos.y);
  //strokeWeight(25);
  circle(exhaust.x,exhaust.y,145);
  //circle(p1.x,p1.y,15); //Position debug
  circle(p2.x,p2.y,15);
  circle(p3.x,p3.y,15);
  circle(p4.x,p4.y,15);
  //circle(p5.x,p5.y,15);
  //circle(p6.x,p6.y,15);
  //circle(p7.x,p7.y,15);
  //circle(p8.x,p8.y,15);
  //circle(p9.x,p9.y,15);
  //circle(p10.x,p10.y,15);
  //circle(p11.x,p11.y,15);
  //circle(p12.x,p12.y,15);
  //circle(p13.x,p13.y,15);
  //circle(p14.x,p14.y,15);
  //circle(p15.x,p15.y,15);
  //circle(p16.x,p16.y,15);
  //circle(p17.x,p17.y,15);
  //circle(p18.x,p18.y,15);
  //circle(p19.x,p19.y,15);
  //circle(p20.x,p20.y,15);
  //circle(p21.x,p21.y,15);
  //circle(p22.x,p22.y,15);
  //circle(p23.x,p23.y,15);
  //circle(p24.x,p24.y,15);
  //circle(p25.x,p25.y,15);
  //circle(p26.x,p26.y,15);
  fill(0);
  int daInt = (floor(carPos.x));
  
  switch(daInt){
    case carPos.x < p2.x:
    carPos.lerp(p2.x+150,p2.y,0,0.02);
    break;
    case daInt >=p2.x:
    carPos.lerp(p3.x+20,p3.y+20,0,0.03);
    break;
    case daInt >=p3.x:
    carPos.lerp(p4.x,p4.y,0,0.03);
    break;
  }
    //if (carPos.x < p2.x){ //alerp and car
    //carPos.lerp(p2.x+150,p2.y,0,0.02);
    //}
    //if (carPos.x >=p2.x){
    //  carPos.lerp(p3.x+20,p3.y+20,0,0.03);
    //}
    //if (carPos.x >=p3.x){
    //  carPos.lerp(p4.x,p4.y,0,0.03);
    //}
  
}
