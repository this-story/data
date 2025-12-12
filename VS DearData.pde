float diameter = 0;
float speed = 10;
boolean check = false;

void setup()
{
  size(1000, 1100);
  ellipseMode(CENTER);
  textAlign(CENTER);
}

void draw()
{
  background(0);
  fill(50);
  stroke(50);
  ellipse(width/2, height/2, width+100, height);
  
  // to make sure the colours stay the same
  fill(0, 0);
  ellipse(1, 2, 3, 4);
  
  // if the mouse has been clicked it will do this
  if (check == true) {
    radar();
    allCircles();
  }
}

// does like a uav scan (detector)
void radar() {
  stroke(0, 255, 0);
  ellipse(width/2, height/2, diameter, diameter);
  diameter += speed;
  // will check if it reached the limit then all that is detected disappears
  if (diameter > width+height - 400) {
    diameter = 0;
    check = false;
  }
}

void mousePressed() {
  check = true;
}

void drawCircles(float xPos, float yPos, float size, color c, int day)
{
  
  fill(c);
  noStroke();
  circle(xPos, yPos, size);
  fill(0);
  textSize(15);
  text(day, xPos, yPos);
}

void allCircles()
{
  float x = 160;
  float y = 150;
  float c1 = 2;
  float c2 = 3;
  float c3 = 4;
  float c4 = 5;
  float c5 = 5;
  float c6 = 6;

  float high = 75;
  float mid = 50;
  float low = 25;

  color red = color(255, 0, 0);
  color yellow = color(255, 255, 0);
  color green = color(0, 255, 0);
  
  // wanted to do a for loop but each circle is unique so figured using a function to draw it would be better

  // row 1
  drawCircles(x, y, low, yellow, 1);
  drawCircles(x*c1, y, mid, yellow, 2);
  drawCircles(x*c2, y, low, yellow, 3);
  drawCircles(x*c3, y, mid, yellow, 4);
  drawCircles(x*c4, y, high, red, 5);

  // row 2
  drawCircles(x, y*c1, mid, yellow, 6);
  drawCircles(x*c1, y*c1, low, yellow, 7);
  drawCircles(x*c2, y*c1, mid, red, 8);
  drawCircles(x*c3, y*c1, mid, yellow, 9);
  drawCircles(x*c4, y*c1, low, yellow, 10);
  
  // row 3
  drawCircles(x, y*c2, mid, yellow, 11);
  drawCircles(x*c1, y*c2, high, red, 12);
  drawCircles(x*c2, y*c2, mid, yellow, 13);
  drawCircles(x*c3, y*c2, low, yellow, 14);
  drawCircles(x*c4, y*c2, mid, green, 15);
  
  // row 4
  drawCircles(x, y*c3, mid, yellow, 16);
  drawCircles(x*c1, y*c3, low, yellow, 17);
  drawCircles(x*c2, y*c3, mid, yellow, 18);
  drawCircles(x*c3, y*c3, high, yellow, 19);
  drawCircles(x*c4, y*c3, mid, yellow, 20);
  
  // row 5
  drawCircles(x, y*c4, low, yellow, 21);
  drawCircles(x*c1, y*c4, mid, red, 22);
  drawCircles(x*c2, y*c4, mid, yellow, 23);
  drawCircles(x*c3, y*c4, low, yellow, 24);
  drawCircles(x*c4, y*c4, mid, yellow, 25);
  
  // row 6
  drawCircles(x, y*c5, mid, red, 26);
  drawCircles(x*c1, y*c5, mid, yellow, 27);
  drawCircles(x*c2, y*c5, low, yellow, 28);
  drawCircles(x*c3, y*c5, mid, yellow, 29);
  drawCircles(x*c4, y*c5, mid, yellow, 30);
  
  // row 7
  drawCircles(x, y*c6, low, yellow, 31);
  drawCircles(x*c1, y*c6, mid, yellow, 32);
  drawCircles(x*c2, y*c6, low, yellow, 33);
  drawCircles(x*c3, y*c6, mid, yellow, 34);
  drawCircles(x*c4, y*c6, high, yellow, 35);
}
