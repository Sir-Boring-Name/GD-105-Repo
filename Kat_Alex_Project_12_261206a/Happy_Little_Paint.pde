class Paint{
  //constructor
  Paint(){
    position = new PVector(0,500);
    velocity = new PVector(50,50);
    paintFill = 0;
    paintSize = 50;
    
  }
  //properties 
  PVector position,velocity;
  int paintFill;
  float paintSize;
  //method
  //void update(){
  //  position.add(velocity);
  //  velocity.add(mouseX-0,mouseY-0);
  //} //we wanted for paint to get smaler as if being flung at the canvas.
  void spawn(){
    position.set(mouseX, mouseY);
    noStroke();
    circle(position.x, position.y,paintSize);
  }
}
