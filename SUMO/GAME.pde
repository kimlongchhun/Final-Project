void game() {
  background(navy);
  fill(220, 180, 120);
  stroke(yellow);
  strokeWeight(8);
  circle(width/2, height/2, ringSize);


  if (wkey) p1y = p1y - 4;
  if (skey) p1y = p1y + 4;
  if (akey) p1x = p1x - 4;
  if (dkey) p1x = p1x + 4;


  if (upkey) p2y = p2y - 4;
  if (downkey) p2y = p2y + 4;
  if (leftkey) p2x = p2x - 4;
  if (rightkey) p2x = p2x + 4;

  fill(pink);
  circle(p1x, p1y, p1d);

  fill(cyan);
  circle(p2x, p2y, p2d);

  float d = dist(p1x, p1y, p2x, p2y);

  if (d < p1d/2 + p2d/2) {

    float pushx = (p2x - p1x) / 10;
    float pushy = (p2y - p1y) / 10;

    p1x = p1x - pushx;
    p1y = p1y - pushy;

    p2x = p2x + pushx;
    p2y = p2y + pushy;
  }


  float d1 = dist(p1x, p1y, width/2, height/2);
  float d2 = dist(p2x, p2y, width/2, height/2);

  if (d1 > ringSize/2) {
    blueWins = false;
    redWins = true;
    mode = GAMEOVER;
  }

  if (d2 > ringSize/2) {
    blueWins = true;
    redWins = false;
    mode = GAMEOVER;
  }
}


void gameClicks() {
}
