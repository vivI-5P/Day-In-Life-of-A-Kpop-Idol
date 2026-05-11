class otherTrainees{
  
  PVector otherTPos, waitPos; // waitPos is waiting room 
  color Clothes, Skin;
  float otherTSpeed; // speed of the other trainees
  int currRoom, roomTime, evaluationTime, myIndex; // myIndex is the index number of the trainee we are loking at 
  boolean underEvaluation, waitingForEval; 
  String reaction; // the judge also gives other trainees a comment/reaction which is stored
  
  otherTrainees(int mIdx){
    this.myIndex = mIdx;
    this.currRoom = int(random(3)); // choses randomly between the 4 rooms
    this.otherTPos = new PVector(b.roomPos[currRoom].x, b.roomPos[currRoom].y); // draws the other trainees in random room position
    this.otherTSpeed = random(2,5); // each other trainee gets a random speed so they don't overlap
    this.roomTime = int (random(0,100)); // randomizing time so they dont switch rooms at same time
    this.underEvaluation = false; // not under evaluation yet 
    this.waitingForEval = false; 
    this.Clothes = color(255, random(0,100),random(0,100));
    this.Skin = color(random(100,255), random(100,220),random(100,200));
    this.waitPos = new PVector(60 + myIndex*50, 450); // waiting room spot
  }
  
  // checks if anyone else(not the trainee we're looking at) is in eval room 
  boolean someoneElseUnderEval(int mIdx){
    
    for( int i =0; i<otherT.length;i++){
      // skipping the trainee we're one and checking if any other is in eval room
      if( i != mIdx && otherT[i].underEvaluation){
        return true; // someone is in eval room
      }
    }
    return false; // no trainee in eval 
  }
  
  // handling movement 
  void update(boolean mainUnderEval, int mIdx){
    
    if (!underEvaluation && !waitingForEval){ // as long as not under evaluation and not waiting to be evaluated
      roomTime++; // count for frame time if not in eval or waiting to be evaluated
      
      if (roomTime > 300 + int (random(70))){ // randomizing so the trainees dont move at the same time
        roomTime = 0; // reset 
        currRoom ++; 
        
        if(currRoom == 3){ 
          // checks if the main trainee or anyone else is in eval room already
          if ( mainUnderEval || someoneElseUnderEval(mIdx)){
            waitingForEval = true; // someone else is there so other trainee has to wait
            currRoom = 2; // stay in the previous vocal practise room until eval is empty
          }
          
          else{
            underEvaluation = true; // eval room is free to go into
            evaluationTime = 0; // resets timer
         }
        }
      }
    }
    
    // checking if the eval room is free to go into
    if(waitingForEval){
      if(!mainUnderEval && !someoneElseUnderEval(mIdx)){ // making sure that eval room is free of any trainees
        waitingForEval = false; // room is free to go into
        underEvaluation = true;
        evaluationTime=0;
        currRoom = 3; // going to eval room now
      }
      moveToTarget(waitPos); // move to waiting pos while waiting
    }
    if (!waitingForEval){
      changeRoom(b.roomPos[currRoom]); // normal movement
    }
    
    if ( underEvaluation){ // we're under evaluation
      
      evaluationTime++; 
    
       if(evaluationTime == 1){ // getting a judge reaction once when other trainee gets to eval room to 
    
          String[] chosenFile; // array that stores the reaction chosen file  
          
          if (int(random(2)) ==0){ // randomly select the file 
            chosenFile = sweetReaction; // if 0, sweet reaction
          }
          
          else{// if 1, harsh reaction
            chosenFile = harshReaction;
          }
          // choose a random reaction of the judge from the selected file
          reaction = chosenFile[int(random(chosenFile.length))];
          j.judgeReaction = reaction; // put the chosen reaction in the text bubble where main trainee see the judge's reaction
       }      
       
       if (evaluationTime > 200){ // resetting and going back to practising
         currRoom = int(random(3));
         underEvaluation = false;
         evaluationTime=0;
         roomTime = int(random(0,100));
         j.judgeReaction = ""; // clears the reaction once the trainee leaves
       }
    }     
  }
  
  // calculating a offset value so when trainees are in same room they don't overlap
  PVector PreventOverlap(){
    float noOverLap = (myIndex - (numOtherTrainees - 1)/2.0) * 35; // makes 35 px space between each trainee in same room to avoid overlap
    return new PVector (noOverLap,0); 
  }
  
  // moving the other trainee to target room using their offset value 
  void changeRoom(PVector targetRoom){
    
    // makes each trainee target a different x pos so they dont overlap 
    PVector noOverLap = PreventOverlap();
    float targetX = targetRoom.x + noOverLap.x; // shifting target x by other trainee offset value
    float targetY = targetRoom.y + noOverLap.y; // so we avoid overlap
    
    if(abs(otherTPos.x - targetX)< otherTSpeed){
      otherTPos.x = targetX;
    }
    
    else if (otherTPos.x > targetX){
      otherTPos.x -= otherTSpeed;
    }
    
    else if (otherTPos.x < targetX){
      otherTPos.x += otherTSpeed; 
    }
    
    if(abs(otherTPos.y - targetY)< otherTSpeed){
      otherTPos.y = targetY;
    }
    
    else if (otherTPos.y > targetY){
      otherTPos.y -= otherTSpeed;
    }
    
    else if (otherTPos.y < targetY){
      otherTPos.y += otherTSpeed; 
    }  
  }
  
  // going to waiting spot now instead of a practise room centre
  void moveToTarget(PVector target){
    
    if(abs(otherTPos.x - target.x)< otherTSpeed){
      otherTPos.x = target.x;
    }
    
    else if (otherTPos.x > target.x){
      otherTPos.x -= otherTSpeed;
    }
    
    else if (otherTPos.x < target.x){
      otherTPos.x += otherTSpeed; 
    }
    
    if(abs(otherTPos.y - target.y)< otherTSpeed){
      otherTPos.y = target.y;
    }
    
    else if (otherTPos.y > target.y){
      otherTPos.y -= otherTSpeed;
    }
    
    else if (otherTPos.y < target.y){
      otherTPos.y += otherTSpeed; 
    }  
  }
    
  void drawOtherTrainees(){
    
    // draws the fellow trainees
    fill(this.Skin);
    circle(otherTPos.x, otherTPos.y, 20);
    fill(this.Clothes);
    rect(otherTPos.x-15, otherTPos.y+15, 20,40); 
 
 // if we're in vocal room 
    if (currRoom == 2){
      fill(255);
      textAlign(LEFT);
      // show music notes as a sign of trainee practising their vocals.
      text(musicNoteA, otherTPos.x -25, otherTPos.y -11);
      text(musicNoteB, otherTPos.x -35, otherTPos.y -11);
      text(musicNoteC, otherTPos.x +25, otherTPos.y +5);
   
    }
      
 
  }
}
