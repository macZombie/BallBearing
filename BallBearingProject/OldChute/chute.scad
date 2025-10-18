//$fn = 128;
$fn = 16;

dia = 8.0;

rad = dia / 2.0;

gutter = 1;


module crossSection(){
    


       difference(){

           translate([0,0]) circle(5);
           
           //translate([-5,-5]) square(10);
           circle(rad);
           translate([-5,-5]) square([5,10]);
    
   
       }
    
      //translate([-1 * gutter ,-5]) square([gutter,5 - rad]);
    
      //translate([-1 * gutter , rad]) square([gutter,5 - rad]);
    
  
    
}


module rail(length){
    
   
    rotate([0,90,90]){

        linear_extrude(height = length, center = false, convexity = 0, twist = 0 )
        translate([0, 0, 0])
        crossSection();
        
    }
    
    
    
    
}


module cornerA(){

        rotate_extrude(convexity = 0)
        translate([10, 0, 0])
        rotate([0,0,-90])
        crossSection();
        
 
}


module crossSectionX(){
    


       difference(){

           translate([-5,-5]) square(10);
           circle(rad);
           translate([-5,-5]) square([5,10]);
    
   
       }
    
      translate([-1 * gutter ,-5]) square([gutter,5 - rad]);
    
      translate([-1 * gutter , rad]) square([gutter,5 - rad]);
    
  
    
}

module cornerX(){

        rotate_extrude(convexity = 10, angle = 90 )
        translate([10, 0, 0])
        rotate([0,0,-90])
        crossSection();
        
 
}

module uTurn(){
    
    translate([10,0,0])
    
    difference(){
        
        
        cornerA();
        
        translate([-15,-15,-5]) cube([30,15,7]);
        
        
    }
    
    
}


module right(){
    
    difference(){
        
        uTurn();
        
        translate([10,0,-5]) cube([15,15,7]);
        
        
    }
    
   
}



module left(){
    
   translate([-20,0,0])
    
    difference(){
        
        uTurn();
        
        translate([-5,0,-5]) cube([15,15,7]);
         
    }
    
   
}



module funnelA(){
    
    cylinder(10,5,5);
    
    translate([0,0,10]) cylinder(15,5,15);
    
    
    
    
    
}

module funnel(){
    
    translate([0,0,1])
    
    difference(){
        
        funnelA();
        
        cylinder(10,rad,rad);
    
        translate([0,0,10]) cylinder(20,rad,18);
        
        translate([0,10,0]) rotate([90,0,0]) cylinder(10,rad,rad);
    
        
    }
    
    difference(){
    
        //translate([-5,-5,-5]) cube([10,10,6]);
        
        translate([0,0,-5]) cylinder(10,5,5);
        
        translate([0,10,0]) rotate([90,0,0]) cylinder(10,rad,rad);
        
        translate([0,0,0]) sphere(rad);
        
    //translate([0,10,0]) rotate([90,0,0]) cylinder(10,rad,rad);
        
        
    }
    
    
}



module plate(){
    
    rail(8);
    
   
        difference(){
    
            translate([0,30,-5] ) cylinder(6,25,25);
            
            translate([0,30, -4 ] ) cylinder(6,23,23);
            
            translate([0,0,0]) rotate([-90,0,0]) cylinder(10,rad,rad);
            
        }
    
    
    
}

/***** START *****/




//crossSection();

//rail(20);



if ( true ) {

    angle = 5 ;
    
    pos = angle;
    
    neg = -1.0 * angle ;
    
    funnel();

     rotate( [ neg , 0 , 0 ] ) rail(20);

        translate([-0.2,22,-1.8])      rotate( [ neg , pos , 0 ] ) right();
    
       // translate([9,28.5,-8]) rotate( [ neg , 0 , -90 ] ) rail(30);
    
        //translate([37,28.5,-13.5]) rotate( [ 0 , 0 , -90 ] ) plate();
    
   // translate([0,0,-18.5]) cylinder(14,5,5);
    
     //translate([0,0,-23.5]) cube([100,5,5]);
    
/*
    
    translate([0,20,0])      rotate( [ angle , 0 , 0 ] ) uTurn();
    translate([40,20,0]) rotate([0,0,180]) uTurn();

    translate([40,20,0]) uTurn();

    translate([80,20,0]) rotate([0,0,180]) uTurn();


    translate([80,20,0]) rotate([0,0,0]) plate();*/

}


//rotate( [ -11, -11, 0 ] ) cornerX();

//crossSectionX();


/***** RUBBLE BELOW HERE *****/


//rail(10);

//corner();

//uTurn();

//right();

//left();

//funnel();

//plate();




