class Tortuga{
  PVector pos;
  PVector dir;
  ArrayList <PVector> pvs;
  ArrayList <PVector> dirs;
  ArrayList <PVector> lista1;
  ArrayList <PVector> lista2;
  ArrayList <PVector> interpol;
  float dt;
  
  Tortuga(){
    
    lista1 = new ArrayList <PVector> ();
    lista2 = new ArrayList <PVector> ();
    for(int i = 0; i<5; i++){
      lista1.add(PVector.random2D().mult(random(10,100)));
      lista2.add(PVector.random2D().mult(random(10,100)));
    }
    
    pos = new PVector(0,0);
    dir = PVector.fromAngle(-HALF_PI);
    pvs = new ArrayList <PVector> ();
    dirs = new ArrayList <PVector> ();
  }
  
  void drawPoints(){
    for(PVector p:pvs){
      circle(p.x,p.y,5);
    }
  }
  void display(){
    dt+= 0.01;
    noFill();
    //fill(255,0,0);
    stroke(255,0,0);
    strokeWeight(2);
    beginShape();
      for(PVector p:pvs){
        vertex(p.x,p.y);
      }
    endShape();
    if(dt>= 1){
      dt = 0;
        for(int i = 0; i<5; i++){
          lista1.set(i,lista2.get(i).copy());
          lista2.set(i,PVector.random2D().mult(random(10,100)));
      }
    }
  }
  
  void rota(float v_){
    dir.rotate(v_);
  }
  
  void restart(){
    dir.setHeading(-HALF_PI);
  }
  
  void mover(float v_){
    dir.setMag(v_);
    pos.add(dir);
    pvs.add(pos.copy());
    dirs.add(dir.copy());
  } 
  
  void itera(int n_){
    for( int i = 0; i<n_-1; i++){
      for(PVector p: dirs){
        p.rotate(TWO_PI/n_);
        pos.add(p);
        pvs.add(pos.copy());
      }
    }    
  }
  
  void itera2(int n_){    
    dirs = new ArrayList <PVector> ();
    for(int i = 0; i<pvs.size()-1; i++){
      PVector p = pvs.get(i+1).copy();
      p.sub(pvs.get(i));
      dirs.add(p);
    }
    pos = pvs.get(pvs.size()-1).copy();
    println(pos);
    itera(n_);
  }
  
  void itera3(int n_){ 
    pvs = new ArrayList <PVector> ();
    interpol = new ArrayList <PVector> ();
    for(int i = 0; i<lista1.size(); i++){
      PVector nuevo = lista1.get(i).copy();
      nuevo.lerp(lista2.get(i),dt);
      interpol.add(nuevo);
    }
    for(PVector p: interpol){
      pvs.add(p);
    }
    pos = pvs.get(0).copy();    
    dirs = new ArrayList <PVector> (); 
    for(int i =pvs.size()-1; i>0; i--){
      PVector p = pvs.get(i-1).copy();
      p.sub(pvs.get(i));
      p.x*=-1;
      dirs.add(p);
    }
    pos = pvs.get(pvs.size()-1).copy();
    for(PVector p: dirs){
        pos.add(p);
        pvs.add(pos.copy());
      }
    itera2(n_);
    
    PVector ref = new PVector(0,0);
    for(PVector p: pvs){
      ref.add(p);
    }
    ref.div(pvs.size());
    for(PVector p: pvs){
      p.sub(ref);
    }
    
    float magMax = 0;
    for(PVector p: pvs){
      if(p.mag()>magMax){
        magMax = p.mag();
      }
    }
    
    float escala= 400/magMax;
    for(PVector p:pvs){
      p.mult(escala);
    }
  }
}

Tortuga una;
boolean estado;
void setup(){
  background(255);
  size(900,900);
  una = new Tortuga();
 
}

void draw(){
  background(255);
  pushMatrix();
  translate(width/2,height/2);
  una.itera3(8);
  una.display();
  popMatrix();
}
