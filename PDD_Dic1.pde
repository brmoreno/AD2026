import geomerative.*;
import shiffman.box2d.*;
import org.jbox2d.collision.shapes.*;
import org.jbox2d.common.*;
import org.jbox2d.dynamics.*;

RFont f;
RShape grp;
RPoint[] points;
Box2DProcessing box2d;
ArrayList <Box> boxes;

void setup(){
  size(900,900);

  // Choice of colors
  background(255);
  fill(255,102,0);
  stroke(0);

  RG.init(this);  
  grp = RG.getText("Foo", "FreeSans.ttf", 300, CENTER);
  RG.setPolygonizer(RG.ADAPTATIVE);
  RG.setPolygonizer(RG.UNIFORMLENGTH);
  RG.setPolygonizerLength(15);
  points = grp.getPoints();
  
  
  
  box2d = new Box2DProcessing(this);
  box2d.createWorld();
  boxes = new ArrayList <Box> ();
  box2d.setGravity(0,0);
  
  for(int i = 0; i<points.length;i++){
    Box b = new Box(points[i].x+width/2,points[i].y+height/2, 10,10);
    boxes.add(b);
  }
}

void draw(){
  background(255);

  noFill();
  stroke(0,0,200,150);
  box2d.step();
  
  // Get the points on the curve's shape
  //RG.setPolygonizer(RG.UNIFORMSTEP);
  //RG.setPolygonizerStep(map(float(mouseY), 0.0, float(height), 0.0, 1.0));
  
 
  
  // If there are any points
 
    
  
  
  if(mousePressed){
    for(Box b:boxes){
    b.escribe();    
    }
  }
  
  for(Box b:boxes){
    b.display();    
  }
}

class Box{
  float w;
  float h;
  Body b;
  float x;
  float y;
  
  Box(float x_, float y_, float w_, float h_){
    x = x_;
    y = y_;
    w = w_;
    h = h_;
    
    PolygonShape sd = new PolygonShape();
    float anchoBox2D = box2d.scalarPixelsToWorld(w_/2);
    float altoBox2D = box2d.scalarPixelsToWorld(h_/2); 
    sd.setAsBox(anchoBox2D,altoBox2D);
    
    FixtureDef fd = new FixtureDef();
    fd.shape = sd;
    fd.density = 1;
    fd.friction = 0.1;
    fd.restitution = 0.5;
  
    BodyDef bd = new BodyDef();
    bd.type = BodyType.DYNAMIC; 
    Vec2 pos = new Vec2(random(width),random(height));
    bd.position.set(box2d.coordPixelsToWorld(pos));
    
    b = box2d.createBody(bd);
    b.createFixture(fd);

  }
  
  void aplicarFuerza(Vec2 f){
    Vec2 pos = b.getWorldCenter();
    b.applyForce(f, pos);
  }
  
  void escribe(){
    moverseA(x,y,30);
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
    Vec2 pos = box2d.getBodyPixelCoord(b);

    float a = b.getAngle();
    pushMatrix();
    translate(pos.x, pos.y);
    rotate(-a);
    rectMode(CENTER);
    fill(255,0,0);
    noStroke();
    rect(0,0,w,h);
    popMatrix();
  }
}
