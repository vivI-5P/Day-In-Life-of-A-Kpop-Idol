class Trainee{

  // Fields 
  
  String traineeName;
  int traineeMentalState, traineeStress;
  float traineeSpeed, traineeEnergy, traineeRanking, traineeWeight;
  PVector traineePos;
  color tClothes, tSkinCol;
  
  // Constructor
  Trainee ( String tN, float tW, int tMS, int tStress, float tSpeed, float tE){
   
   this.traineeName = tN;
   this.traineeMentalState = tMS; 
   this.traineeWeight = tW;
   this.traineeStress = tStress;
   this.traineeSpeed = tSpeed;
   this.traineeRanking = 0;
   this.traineeEnergy = tE;
   this.traineePos = new PVector(150, 215); // trainee starting position
   this.tClothes = color(255, random(0,100),random(0,100));
   this.tSkinCol = color(random(100,255), random(100,220),random(100,200));
  }  
  
  // Methods
  
  void drawTrainee(){
    
    // draws trainee with clothes
    fill(this.tSkinCol);
    circle(traineePos.x, traineePos.y, 30);
    
    fill(this.tClothes);
    rect(traineePos.x-15, traineePos.y+15, 30,40);
    
    // trainee name label
    fill(255);
    textAlign(CENTER);
    textSize(15);
    text("Trainee: "+ traineeName, traineePos.x,traineePos.y-25);
    
    // if in vocal practise room
    if (currRoom == 2){
      fill(255);
      textAlign(LEFT);
      
      // show music notes to represent trainee's vocal practise session
      text(musicNoteA, traineePos.x -25, traineePos.y -11);
      text(musicNoteB, traineePos.x -35, traineePos.y -11);
      text(musicNoteC, traineePos.x +25, traineePos.y +5);
    }
  }

  
  // moves trainee to next practise room
  void moveToNextRoom(PVector targetRoom){
    if (abs(traineePos.x - targetRoom.x) < traineeSpeed){//absolute for checking if trainee is close to target room to get them their in a snap
      traineePos.x = targetRoom.x; // getting trainee to next room using horizontal movement
    }
    else if(traineePos.x > targetRoom.x){ // if trainee is past the target room, bring them back
      traineePos.x -= traineeSpeed;  // reduce their speed as well
    }
    else if(traineePos.x < targetRoom.x){ // if their still far from the target room
      traineePos.x += traineeSpeed; // add their speed to their x position
    }
   
  if (abs(traineePos.y - targetRoom.y) < traineeSpeed){ 
      traineePos.y = targetRoom.y; // getting trainee to next room using their vertical movement
    }
    else if(traineePos.y > targetRoom.y){ // if trainee is past the target room, bring them back
      traineePos.y -= traineeSpeed;      
    }
    else if(traineePos.y < targetRoom.y){
      traineePos.y += traineeSpeed;
    }
  }
  
  void updateStress(float tR){ // updates trainee stress level based on their tranking
    if(tR >= 50){
      this.traineeStress -= 5; // less stress
      
      if (this.traineeStress <= 0){
        this.traineeStress = 0; // realistically stress can't be negative
      }
    }
    else{
      this.traineeStress += 5; //more stress
    }
  
  }
  
  void updateWeight(float tStress){ // updates weight based on their stress level
    if (tStress > 50){
      this.traineeWeight += 5;
    }
    else{
      this.traineeWeight -= 5;    
      
      if (this.traineeWeight <= 0){
        this.traineeWeight = 0; // weight can never be negative
      }
    }
  
  }
  
  void updateMentalState (float tR, float tStress){// updates mental state based on ranking and stress level
    if ( tR >= 50){
      this.traineeMentalState += 5; 
      this.traineeStress = int(tStress) - 5; // using the parameter passed
      
       if (tStress <= 0){
        this.traineeStress = 0; // stress can't be -ve
      }
    }
    
    else{
      this.traineeMentalState -= 5;
      this.traineeStress = int(tStress) + 5;
       
      if (this.traineeMentalState <= 0){
        this.traineeMentalState = 0; // mental state can't be -ve
      }
    }
  
  }
  
}
