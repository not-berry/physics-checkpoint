import fisica.*;

//palette
color blue   = color(29, 178, 242);
color brown  = color(166, 120, 24);
color green  = color(74, 163, 57);
color red    = color(224, 80, 61);
color yellow = color(242, 215, 16);
color gray = #464646;
color black = 0;
color white = 255;

//assets
PImage oiia;

float cloudX = -100;
float cloudX2 = 500;

FPoly topPlatform; 
FPoly bottomPlatform;
FPoly bucket;

//fisica
FWorld world;


Button[] myButtons;
boolean mouseReleased = false;
boolean wasPressed = false;


float grav = 900;
boolean spawnable = true;

void setup() {
  //make window
  size(800, 800);
  
  //load resources
  oiia = loadImage("oiia.jpeg");

  //initialise world
  makeWorld();

  //add terrain to world
  makeTopPlatform();
  makeBottomPlatform();
  makeBucket();
  
  myButtons = new Button[2];
  myButtons[0] = new Button(white,black, white, 120,height-80, 200,100, 10, 5, "GRAV", 75, false, "plus.jpg");
  myButtons[1] = new Button(white,black, white, width-120,height-80, 200,100, 10, 5, "+/-", 75, false, "plus.jpg");
}

//===========================================================================================

void makeWorld() {
  Fisica.init(this);
  world = new FWorld();
  world.setGravity(0, grav);
}

//===========================================================================================

void makeTopPlatform() {
  topPlatform = new FPoly();

  //plot the vertices of this platform
  topPlatform.vertex(-100, 60);
  topPlatform.vertex(200, 240);
  topPlatform.vertex(200, 340);
  topPlatform.vertex(-100, 160);

  // define properties
  topPlatform.setStatic(true);
  topPlatform.setFillColor(brown);
  topPlatform.setFriction(0.1);

  //put it in the world
  world.add(topPlatform);
}

//===========================================================================================

void makeBottomPlatform() {
  bottomPlatform = new FPoly();

  //plot the vertices of this platform
  bottomPlatform.vertex(900, 60);
  bottomPlatform.vertex(600, 240);
  bottomPlatform.vertex(600, 340);
  bottomPlatform.vertex(900, 160);

  // define properties
  bottomPlatform.setStatic(true);
  bottomPlatform.setFillColor(brown);
  bottomPlatform.setFriction(0);

  //put it in the world
  world.add(bottomPlatform);
}


//===========================================================================================

void makeBucket() {
  bucket = new FPoly();

  //plot the vertices of this platform
  bucket.vertex(300, 400);
  bucket.vertex(300, 700);
  bucket.vertex(500, 700);
  bucket.vertex(500, 400);
  bucket.vertex(550, 400);
  bucket.vertex(550, 750);
  bucket.vertex(250, 750);
  bucket.vertex(250, 400);

  // define properties
  bucket.setStatic(true);
  bucket.setFillColor(gray);
  bucket.setFriction(0);

  //put it in the world
  world.add(bucket);
}


//===========================================================================================

void draw() {
  //println("x: " + mouseX + " y: " + mouseY);
  background(blue);

  if (frameCount % 50 == 0 && spawnable) {  //Every 20 frames ...
    makeCircle();
    makeBlob();
    makeBox();
    makeBird();
  }
  
  cloudX2++;
  c(white,white, 10, 100);
  circle(cloudX2, 600, 100);
  circle(cloudX2-40, 630, 60);
  circle(cloudX2+40, 630, 60);
  if(cloudX2 >= width+100) cloudX2 = -100;
  
  world.step();  //get box2D to calculate all the forces and new positions
  world.draw();  //ask box2D to convert this world to processing screen coordinates and draw
  
  cloudX++;
  c(white,white, 10, 100);
  circle(cloudX, 300, 100);
  circle(cloudX-40, 330, 60);
  circle(cloudX+40, 330, 60);
  if(cloudX >= width+100) cloudX = -100;
  
  click();
  
  myButtons[0].show();
  myButtons[0].act();
  if(myButtons[0].clicked) {
    if(grav == 900) grav = 0;
    else if(grav == 0) grav = 900;
    world.setGravity(0, grav);
  }
  
  myButtons[1].show();
  myButtons[1].act();
  if(myButtons[1].clicked) {
    if(spawnable) spawnable = false;
    else if (!spawnable) spawnable = true;
  }
}


//===========================================================================================

void makeCircle() {
  FCircle circle = new FCircle(50);
  circle.setPosition(random(100,width-100), -5);

  //set visuals
  circle.setStroke(0);
  circle.setStrokeWeight(2);
  circle.setFillColor(red);

  //set physical properties
  circle.setDensity(0.2);
  circle.setFriction(1);
  circle.setRestitution(1);

  //add to world
  world.add(circle);
}

//===========================================================================================

void makeBlob() {
  FBlob blob = new FBlob();

  //set visuals
  blob.setAsCircle(random(100,width-100), -5, 50);
  blob.setStroke(0);
  blob.setStrokeWeight(2);
  blob.setFillColor(yellow);

  //set physical properties
  blob.setDensity(0.2);
  blob.setFriction(1);
  blob.setRestitution(0.25);

  //add to the world
  world.add(blob);
}

//===========================================================================================

void makeBox() {
  FBox box = new FBox(90,50);
  box.setPosition(random(100,width-100), -5);

  //set visuals
  box.setStroke(0);
  box.setStrokeWeight(2);
  box.setFillColor(green);
  box.attachImage(oiia);
  oiia.resize(90,50);

  //set physical properties
  box.setDensity(0.2);
  box.setFriction(1);
  box.setRestitution(1.3);
  world.add(box);
}

//===========================================================================================

void makeBird() {
  FCircle bird = new FCircle(48);
  bird.setPosition(random(100,width-100), -5);


  //set physical properties
  bird.setDensity(0.8);
  bird.setFriction(1);
  bird.setRestitution(0.5);
  world.add(bird);
}
