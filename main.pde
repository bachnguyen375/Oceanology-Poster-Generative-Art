int h = 50;
int w = 50;
PImage img;
PImage img2;
PFont arial;
int time = 0;

void setup(){
  size(700,900);
  background(250,248,246);
  arial = loadFont("ArialUnicodeMS-48.vlw");
  randomSeed(0);
  noFill();
  pixelDensity(2);
  smooth();
  img = loadImage("jellyfish.png");
  img2 = loadImage("jellyfish.png");
  img2.loadPixels();
  for (int i = 0; i < img2.pixels.length; i++){
    float a = map(i, 0, img2.pixels.length, 170, 0);
    float r = red(img2.pixels[i]);
    float g = green(img2.pixels[i]);
    float b = blue(img2.pixels[i]);
    if(img2.pixels[i] != 0){
      img2.pixels[i] = color(r-100,g-100,b-100,a);
    }
  }
  img2.updatePixels();
}

void draw(){
  background(250,248,246);
  image(img2,0,250,img2.width*4/3, img2.height*4/3);
  
  //grainy-gradient-background
  for(int y = h; y <= height - h; y++){
    for (int x = w; x <= width - w; x++){
      float grain1 = random(0,100);
      float grain2 = random(0,30);
      float B = map(y, h, height-h, 200, 50);
      stroke(min(B,B-grain1),B+30-grain2,B+55);
      point(x,y);
    }
  }
  noLoop();

  //word-art
  textSize(100);
  fill(0);
  text("OCEANOLOGY", 20, 85);
  textSize(45);
  text("#", 520, 120);
  textSize(80);
  text("101", 545, 120);
  
  textFont(arial);
  textSize(20);
  fill(250,248,250);
  
  text("Seminar - Lab", 80, 160);
  text("Prof. Cindy van Dover", 440, 160);
  text("CCTE3110", 90, 190);
  text("Mon Wed 10:00 - 12:00", 100, 220);
  textSize(15);

  String longText = "Welcome to Introduction to Oceanology, where we explore the science of the sea and its vital role on Earth. This course examines ocean currents, marine ecosystems, and environmental challenges, combining biology, chemistry, geology, and physics to understand how the ocean shapes our planet and supports life across diverse, interconnected systems.";
  justifyText(longText, 120, 390, 270);
  //text(longText, 120, 250, 270, 400);
  
  //jellyfish-image-sampler
  strokeWeight(1);
  imageSampler(img);
  
  //weird-data-sequence:
  for (int i = 0; i < 24; i++){
    float x = random(width);
    float y = random(180,400);
    float s = random(20, 80);
    noFill();
    stroke(random(200,255),150,random(200,255), 200);
    strokeWeight(2);
    rect(x,y,s,s);
  }
  
  //weird-line:
  for(int i = 0; i<15; i++){
    float randX = random(width);
    float randY = random(height);
    randomLine(randX,randY);
  }
  
  stroke(250,248,246);
  line(400,100,800,100);
  stroke(0,0,0);
  line(80,550,350,550);
}

void randomLine(float startX, float startY){
  float endY = height - startY - 2*h;
  for(float y = startY; y < endY; y++){
     float gradient_r = map(y, startY, endY, 250, 0);
     float gradient_b = map(y, h, height-h, 248, 0);
     float gradient_g = map(y, h, height-h, 246, 0);
     stroke(gradient_r,gradient_b,gradient_g,200);
     point(startX,y);
  }
}


void imageSampler(PImage sample){

  translate(0,250);
  sample.loadPixels();
  
  for (int yImg = 0; yImg < sample.height; yImg++){
    for (int xImg = 0; xImg < sample.width; xImg++){
      int index = xImg+yImg*sample.width;
      color c = sample.pixels[max(0,min(249743,int(random(index-3,index+3))))];
      //print(c);
      if (c==0){
        fill(255,255,255,0);
        stroke(255,255,255,0);
      }
      else{
        float r = red(c);
        float b = blue(c);
        fill(r,0,b,80);
        stroke(c,180);
      }
      if(time > 4){
        rect(xImg*4/3,yImg*4/3,4/3,4/3);
        time = 0;
      }
      else if(time==2){   
        if(xImg*4/3 < 425){rect(xImg*4/3,yImg*4/3 + random(0,0),4/3,4/3);}
        else{rect(xImg*4/3,yImg*4/3 + random(0,100),4/3,4/3);}
        time+=1;
      } 
      else{
        if(xImg*4/3 < 200){rect(xImg*4/3,yImg*4/3 + random(-100,0),4/3,4/3);}
        if(xImg*4/3 < 425){rect(xImg*4/3,yImg*4/3 + random(-50,0),4/3,4/3);}
        else{rect(xImg*4/3,yImg*4/3 + random(-100,0),4/3,4/3);}
        time+=1;
      }
    }
  }
}

void justifyText(String para, int cxLeft, int cxRight, int cy){
  String[] words = split(para, " ");
  String line = "";
  
  for (String w : words){
    String testLine = line + w + " ";
    if (textWidth(testLine) > (cxRight-cxLeft)){
      drawJustifiedLine(line.trim(), cxLeft, cy, cxRight-cxLeft);
      cy += 15;
      line = w + " ";
    } else {
      line = testLine;
    }
  }
  // Draw last line (left-aligned)
  text(line.trim(), cxLeft, cy);
}

void drawJustifiedLine(String line, float cxLeft, float cy, float widthLimit) {
  String[] words = split(line, ' ');
  if (words.length == 1) { 
    text(words[0], cxLeft, cy); 
    return;
  }

  float totalWordWidth = 0;
  for (String w : words) totalWordWidth += textWidth(w);
  float spaceWidth = (widthLimit - totalWordWidth) / (words.length - 1);

  float cx = cxLeft;
  for (int i = 0; i < words.length; i++) {
    text(words[i], cx, cy);
    cx += textWidth(words[i]) + spaceWidth;
  }
}

void keyPressed(){
  //For control
  if(key == '1'){noLoop();}
  if(key == '2'){loop();}
  if(key == '3'){background(250,248,246);}
}
