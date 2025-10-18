$fn = 32;

/***************************************************/

module scadCrossSection(){
     

   difference(){
       
        translate([0,0]) circle(5);
		
        circle(3.5);

        translate([-6,0]) square([12,6]);
    
   
     }       
       
}

/***************************************************/


module scadForward(length){
    
   
	rotate([90,0,180]){

		linear_extrude(height = length, center = false, convexity = 0, twist = 0 ) scadCrossSection();
        
	}
    
    
    
}

/***************************************************/

module scadCircleSegment(rotation){

    rotate_extrude(angle=rotation){
    
        translate([25,0]) scadCrossSection();
    
    }
    
}


/***************************************************/

module scadTurn(angle){
    
   if ( angle >= 0.00 ){
    
        translate([-25,0,0]) rotate([0,0,0]) scadCircleSegment(angle);
       
   }else{
       

       translate([25,0,0]) rotate([0,0, 180 ]) scadCircleSegment(angle);
   
       }
    
}


/***************************************************/
/***************************************************/
/***************************************************/




scadForward(25);

scadTurn(60);

scadTurn(-60);






