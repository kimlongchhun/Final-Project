void gameover() {
  background(0);
  textAlign(CENTER, CENTER);

  fill(255);
  textSize(100);
  text("GAME OVER", width/2, 250);

  textSize(80);

  if (redWins) {
    fill(255, 0, 0);
    text("RED WON", width/2, 450);
  } else if (blueWins) {
    fill(0, 0, 255);
    text("BLUE WON", width/2, 450);
  }
}




void gameoverClicks() {
  resetGame();
}
