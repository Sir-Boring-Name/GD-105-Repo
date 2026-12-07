class Car{
  //constructor
  Car(){
    position = new PVector();
    velocity = new PVector(0,0);
    //textFill = #CA5CA5; //carcar  temporary will be movbuhedddd
    rotation =  0;
  }
  //properties
  PVector position, velocity;
  float rotation;
  //method
  void drive(){
    if (carPos.x > p2.x){ //alerp and car
    carPos.lerp(p2.x+90,p2.y,0,0.01);
    }
    if (carPos.x >=p2.x-85){
      carPos.lerp(p3.x,p3.y,0,0.03);
    }
    if (carPos.x >=p4.x-85){
      carPos.lerp(p4.x,p4.y,0,0.03);
    }
  }
  void vroom(){
    velocity.add(2,0);
  }
}
