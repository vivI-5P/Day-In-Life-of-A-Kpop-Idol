class trainingBuilding{
  
  // Fields 
  
  Boolean underEvaluation;
  PVector[] roomPos = new PVector [4]; // makes space in ram for 4 positions for the 4 rooms
  
    
  // Constructor
  trainingBuilding( ){
    
    this.underEvaluation = false; // not under evaluation yet
    
    //setting each rooms position
    roomPos[0] = new PVector (130,150); // gym
    roomPos[1] = new PVector (400,150); // dance
    roomPos[2] = new PVector (670,150); // vocal
    roomPos[3] = new PVector (400,450);  // evaluation
    
    }
  
  // Methods
  
  void drawRoom(){
    
    // draws all rooms along with their titles
    fill(128, 0, 128); // purple color for kpop
    
    rect(0,0,260,290); // gym
    rect(270,0,260,290); // dance 
    rect(540,0,260,290); // vocal
    
    //dumbell for gym
    fill(0);
    rect(90,240,70,10); // 45 bar
    circle(83,244,18); // left weight
    circle(151,244,18); // right weight

    fill(255,0,0); // red for scary evaluation room
    rect(0,300,800,300); // evaluation room
    
    // titles
    fill(255); 
    text("\u266C VOCAL ROOM \u266A", 610, 250);
    text( "\uD83D\uDD7A DANCE STUDIO \uD83D\uDC83", 350, 250);
    text( "GYM", 100, 250);
    text( "EVALUATION ROOM", 350, 550);
    text("WAITING ROOM", 50, 550);
    
    
  }
}
