void intro() {
  background(pink);

  fill(0);
  textAlign(CENTER, CENTER);
  textSize(80);
  text("SUMO GAME", width/2, 250);


  fill(200, 50, 50);
  rectMode(CENTER);
  rect(width/2, 700, 250, 100, 20);

  fill(255);
  textSize(40);
  text("ENTER", width/2, 700);
}




void introClicks() {
  if (mouseX > width/2 - 125 && mouseX < width/2 + 125 &&  mouseY > 650 &&  mouseY < 750) {
    mode = GAME;   
  }
}
