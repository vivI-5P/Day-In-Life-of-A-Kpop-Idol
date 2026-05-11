/////// DAY IN LIFE OF A KPOP TRAINEE SIMULATOR////////

// user controls 

import g4p_controls.*;

// the harsh and sweet comments file can be updated by the user 
float traineeSpeed = 5; //trainee's speed of going through the practise rooms
float judgeMeanessLevel = 3;
int initialMentalState = 0; // neutral
String traineeName = "Your Name";
int practiseCycle = 1; // trainee cycles through all 4 rooms 5 times
float initialTraineeWeight = 40; // in kg
float initialTraineeEnergy = 50;


//Global Variables

Trainee t;
Judge j;
trainingBuilding b;
otherTrainees[] otherT; 

int cyclesPassed = 0;
int currRoom = 0;
int roomTime = 0; // frame counter 
int evaluationTime = 0; 
int numOtherTrainees = 2;

//importing uni codes for music and text font
PFont font;
String musicNoteA = "\u266A";
String musicNoteB = "\u266B";
String musicNoteC = "\u266F";

String[] sweetReaction; // files with the judge's reactions
String[] harshReaction;

void setup(){
  size(800, 600);
  
  font = createFont("Arial Unicode MS", 25); // arial supports the unicodes I need for the room titles
  textFont(font);
  
  createGUI();
  
  //reads the files 
  sweetReaction = loadStrings("Judge's Sweet Reaction.txt");
  harshReaction = loadStrings("Judge's Harsh Reaction.txt");

// creates the trainee, judge and training buidling
  t = new Trainee("YourName", initialTraineeWeight,initialMentalState,0, traineeSpeed, initialTraineeEnergy);
  j = new Judge("YG", int( judgeMeanessLevel));
  b = new trainingBuilding();
  
  otherT = new otherTrainees[numOtherTrainees]; // makes space in ram for other trainees
  
  for (int i = 0; i < otherT.length; i++){
    otherT[i] = new otherTrainees(i); // making sure the output doesn't look packed
  }
  
}

void draw(){

  background (0);
  
// draws all objects
  b.drawRoom();
  j.drawJudge();
  t.drawTrainee();
  
  // displays trainee stats 
  fill(255);
  textAlign(LEFT);
  textSize(15);
  text("Stress: " + t.traineeStress, 40,40);
  text("Mental State: " + t.traineeMentalState, 40,60);
  text("Weight: " + t.traineeWeight, 40,80);
  text("Ranking: " + t.traineeRanking, 40,100);
  
  boolean otherInEval = false;
  for( int i = 0; i < otherT.length; i++){
    if(otherT[i].underEvaluation){
      otherInEval = true;
    }
  }
  
  if ( currRoom == 3&& otherInEval){
    currRoom = 2; // pushes back trainee to vocal room to wait for the eval room to free up
  }
  
  //updates boolean based on the the room trainee should be in
  b.underEvaluation = (currRoom == 3);    

  if( !b.underEvaluation){ // if trainee isnt being evaluated
    
    roomTime += 1; // frame count increases
    
    if (roomTime > 100){ // resetting values and making trainee go to next room
       roomTime = 0;
       currRoom += 1;
       
// after one cycle is completed go back to looping or under evaluation based on the user's prefrence
       if (currRoom > 2 && cyclesPassed < practiseCycle){
          currRoom = 0;
          cyclesPassed += 1;
          t.traineeSpeed += 3; // increases speed after each practise cycle
          
   //after all cycles completed go under evaluation        
          if ( cyclesPassed == practiseCycle){
            currRoom = 3; // evaluation room
            t.traineeRanking = j.rateTrainee(t); // connects the two so the trainee rank is available to trainee as well
            t.updateStress(t.traineeRanking);
            t.updateWeight(t.traineeStress);
            t.updateMentalState(t.traineeRanking, t.traineeStress);
          }
       }
     }
   }
   
  // pauses in evaluation while trainee performs then judge gives a reaction
  if(b.underEvaluation && abs(t.traineePos.y-450)<10){
      evaluationTime += 1;
      
      // shows judge's reaction only after trainee arives in the evaluation room
      if(evaluationTime == 60){
        j.judgeReaction = j.meanJudgeReaction(t.traineeRanking);
      }
      if(evaluationTime > 200){ //restarting the animation after trainee is evaluated
        evaluationTime =0;
        cyclesPassed = 0;
        currRoom = 0;
        j.judgeReaction = ""; //erases judge reaction since animation repeats
     }
   }
  
  if (currRoom > 3){
    currRoom = 3; // makes sure we don't go past our room number
  }
  
  // moves trainee to next room once required practice cycles are done
  t.moveToNextRoom(b.roomPos[currRoom]); 
  
  boolean mainUnderEval = (currRoom == 3);
  // draws other trainees
  for(int i =0; i<otherT.length; i++){
    otherT[i].update(mainUnderEval, i);
    otherT[i].drawOtherTrainees();
  }
  
  
}
