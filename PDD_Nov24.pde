import shiffman.box2d.*;
import org.jbox2d.collision.shapes.*;
import org.jbox2d.common.*;
import org.jbox2d.dynamics.*;

Box2DProcessing box2d;
ArrayList <Box> boxes;
PFont fuente;



void setup(){
  size(900,900);
  box2d = new Box2DProcessing(this);
  box2d.createWorld();
  boxes = new ArrayList <Box> ();
  box2d.setGravity(0,0);
  fuente = createFont("Futura", 20);
}


void draw(){
   box2d.step();
  if(keyPressed){
     boxes.add(new Box(mouseX,mouseY,key,40));
  }
  background(255);
  
  if(mousePressed){
    for(Box b:boxes){
      b.irADestino();
    }
  }
  
  
  
  for(Box b:boxes){
    b.display();
  }
  
  
}

void keyPressed(){
  //if(key == 'a'){
  //   box2d.setGravity(0,0);
  //}
  //if(key == 's'){
  //   box2d.setGravity(0,10);
  //}
  //if(key == 'd'){
  //   box2d.setGravity(0,-10);
  //}
}


class Box{
  float w;
  float h;
  Body b;
  char c;
  int tam;
  PGraphics lienzo;
  PImage recorte;
  float destinoX;
  float destinoY;
  
  Box(float x_, float y_, char c_, int tam_){
    c= c_;
    tam = tam_;
    textFont(fuente);
    textSize(tam);
    lienzo = createGraphics(ceil(textWidth(c)),tam*3);
    lienzo.beginDraw();
    lienzo.background(0,0,0,0);
    lienzo.fill(0);
    lienzo.textFont(fuente);
    lienzo.textSize(tam);
    lienzo.text(c,0,tam*2);
    lienzo.endDraw();
    
    int primero = 0;
    int ultimo = 0;
    lienzo.loadPixels();
    for(int i = 0; i<lienzo.pixels.length; i++){
      if(lienzo.pixels[i] != color(0,0,0,0)){
        primero = i/lienzo.width;
        println(i);
        break;
      }
    }
 
    for(int i = lienzo.pixels.length-1; i>0; i--){
      if(lienzo.pixels[i]!= color(0,0,0,0)){
        
        ultimo = i/lienzo.width;
        break;
      }
    }
    w = textWidth(c);
    recorte = lienzo.get(0,primero,lienzo.width,ultimo-primero);
    h = recorte.height;
    
    PolygonShape sd = new PolygonShape();
    float anchoBox2D = box2d.scalarPixelsToWorld(w/2);
    float altoBox2D = box2d.scalarPixelsToWorld(h/2); 
    sd.setAsBox(anchoBox2D,altoBox2D);
    
    FixtureDef fd = new FixtureDef();
    fd.shape = sd;
    fd.density = 1;
    fd.friction = 0.1;
    fd.restitution = 0.5;
  
    BodyDef bd = new BodyDef();
    bd.type = BodyType.DYNAMIC; 
    Vec2 pos = new Vec2(x_,y_);
    bd.position.set(box2d.coordPixelsToWorld(pos));
    
    b = box2d.createBody(bd);
    b.createFixture(fd);
    //b.setLinearVelocity(new Vec2(random(-5,5),random(-5,5)));
    //b.setAngularVelocity(random(-10,10));
    
    // pasar valores de posición final
    destinoX = random(width);
    destinoY = random(height);
  }
  
  void aplicarFuerza(Vec2 f){
    Vec2 pos = b.getWorldCenter();
    b.applyForce(f, pos);
    
  }
  
  void irADestino(){
    moverseA(destinoX,destinoY,50);
    Vec2 pr = box2d.coordPixelsToWorld(destinoX,destinoY);
    Vec2 pos = b.getWorldCenter();
    float distancia = dist(pr.x,pr.y,pos.x,pos.y);
    if(distancia <1){
      b.setLinearVelocity(new Vec2(0,0));
    }
  }
  
  
  void moverseA(float x_, float y_, float d_){
    Vec2 pr = box2d.coordPixelsToWorld(x_,y_);
    Vec2 pos = b.getWorldCenter();
    Vec2 f = pr.sub(pos);
    f.normalize();
    f.mulLocal(d_);
    b.applyForce(f,pos);
  }
  
  
  
  
  
  void display(){
    fill(255,0,0);
    circle(destinoX,destinoY,3);
    Vec2 pos = box2d.getBodyPixelCoord(b);
    float a = b.getAngle();
    pushMatrix();
    translate(pos.x, pos.y);
    rotate(-a);
    rectMode(CENTER);
    fill(255,0,0);
    noStroke();
    imageMode(CENTER);
    image(recorte,0,0);
    popMatrix();
  }
}
