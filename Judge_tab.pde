class Judge{
  
  // Fields 
  
  String judgeName, judgeReaction;
  int judgeMeaness;
  PVector judgePos;
  color jClothes, jSkinCol;
  
  // Constructor
  Judge (String jN, int jM){
  this.judgeName = jN;
  this.judgeReaction = ""; //empty since its all in a text file
  this.judgeMeaness = jM;
  this.judgePos = new PVector (650 , 450); // judge's position vector
  this.jClothes = color(255, random(0,100),random(0,100));
  this.jSkinCol = color(random(100,255), random(100,220),random(100,200));
  
  }
  
  // Methods
  void drawJudge(){
    
    // draws judge
    fill(this.jSkinCol);
    circle(judgePos.x, judgePos.y, 30);

    fill(this.jClothes); // judges clothes
    rect(judgePos.x-15, judgePos.y+15, 30,40);
    
    fill(255);
    textAlign(LEFT);
    text(judgeName,judgePos.x,judgePos.y-30); // shows name of the judge
    
    //shows judge's reaction/comment
    fill(255);
    textSize(15);
    rect(judgePos.x -235, judgePos.y-90,220,60,50); // text bubble for judge reaction
    fill(0);
    text(judgeReaction, judgePos.x -220, judgePos.y -80, 200,50);
  
  }
  
  // calculates the trainees ranking based on their stats and the judges meaness
  float rateTrainee(Trainee t){
    float ranking = t.traineeEnergy - (t.traineeStress * 2) + (t.traineeMentalState * 2) - (judgeMeaness * 2);
    return ranking;
  }
  
  // returns a reaction of the judge based on the trainee's rank 
  String meanJudgeReaction( float ranking) {
    if ( ranking >= 30){
      return sweetReaction[int(random(sweetReaction.length))];
    }
    else{
      return harshReaction[int(random(harshReaction.length))];
  } 
  
 }

}
