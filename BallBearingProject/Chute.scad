$fn = 64;


module ball(){

    translate([0,0,0]) sphere(3.25);
    
    
}



    
module straightA(y){

    translate([0,0,0]) cube([10,y,10]); // dummy shape

}


module straight(y){

    difference(){

        straightA(y);

        translate([5,-0.001,5]) rotate([-90,0,0]) cylinder(y+ 0.002,3.25,3.25);
        
        translate([-0.001,-0.001,5]) cube([10.002,y + 0.002,10]); 

    }

}


module leftCorner(){


 r = 25;
 
 for ( i = [ 0 : 1 : 90 ]){
 
    x = r * cos(i) - r;
    
    y = r * sin(i);
    
    translate([x,y,0] ) rotate([0,0,i]) straight(1);
 
 
 }
 
 
}

module rightCorner(){


 r = 25;
 
 for ( i = [ 0 : 1 : 90 ]){
 
    x = -1 * r * cos(i) + 20 ;
    
    y = r * sin(i);
    
    translate( [x,y,0] ) rotate([0,0,i * -1]) straight(1);
 
 
 }
 
 
}


module ess(){

    straight(10);

    translate([0,10,0]) leftCorner();

    translate([-26,35,0]) rotate([0,0,90]) #straight(10);

    translate([-36,40,0]) rotate([0,0,90]) rightCorner();
    
    
}

translate([0,0,0]) ess();

translate([-61,60,0]) ess();


