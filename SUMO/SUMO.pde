//Sumo Game
//Kimlong Chhun
//Block 2-1
//Mode Framework

int mode;
final int INTRO = 1;
final int GAME = 2;
final int GAMEOVER = 3;


//Integers
boolean redWins = false;
boolean blueWins = false;

//Keyboard
boolean wkey, akey, skey, dkey;
boolean upkey, downkey, leftkey, rightkey;

color black      = #0D0D0D;
color white      = #FFFFFF;
color cyan       = #00F5FF;
color pink       = #FF2E88;
color purple     = #9D4EDD;
color yellow     = #FFD60A;
color navy = #0B132B;

//Variable
float p1x, p1y, p1d;
float p2x, p2y, p2d;
float ringSize = 500;



void setup() {
  size(900, 900);
  mode = INTRO;

  p1x = 350;
  p1y = 450;
  p1d = 60;

  p2x = 550;
  p2y = 450;
  p2d = 60;
}


void draw() {
  if (mode == INTRO) {
    intro();
  } else if (mode == GAME) {
    game();
  } else if (mode == GAMEOVER) {
    gameover();
  } else {
    println("Mode error: " + mode);
  }
}

void resetGame() {

  p1x = 350;
  p1y = 450;

  p2x = 550;
  p2y = 450;

  redWins = false;
  blueWins = false;

  mode = INTRO;
}
