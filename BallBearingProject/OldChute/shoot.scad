// Start of shoot.scad


$fn = 16;

dia = 7.0;

rad = 3.5;

gutter = 1.0;

thetaH = 0.0;

thetaV = 0.0;

chipLen = 2.0;


	
	
module crossSection(){
    


       difference(){
       
		translate([0,0]) circle(5);
		
		circle(rad);
          
		translate([-6,-6]) square([6,12]);
    
   
       }
      
}


module rail(length){
    
   
    rotate([0,90,90]){

        linear_extrude(height = length, center = false, convexity = 0, twist = 0 )
        translate([0, 0, 0])
        crossSection();
        
    }
    
    
    
    
}



module tRail(x,y,z,gradient,turn,length){

    translate([x,y,z]) rotate([gradient,0,turn]) rail(length);


}


module vChip( start , stop ){
    
    r = 10;

    for ( i = [ start : 1 : stop ] ){

        rotate([ i , 0 , 0 ] ) rail(1);
    
    }
    
    
}

module hChip( start , stop ){
    
    r = 10;
    
    if ( start < stop ){

        for ( i = [ start : 2.0 : stop ] ){

            translate([ r * cos(i) , r * sin(i) , 0 ] ) rotate([ 0 , 0 , i ] ) rail(1);
    
        }
        
    }else{
        
        for ( i = [ stop : 2.0 : start] ){

            translate([ r * cos(i) , r * sin(i) , 0 ] ) rotate([ 0 , 0 , i ] ) rail(1);
    
        }
        
        
    }
    
    
}	



module rTurn(angle){

    
    slopeCompensation = 2.0 ; // 360 / 180

   
    
    m = -1.0 * tan(gradient);
 

    translate([ 0 + curve ,50 * cos( gradient ) , 50 * sin( gradient  ) ]){

    
        for ( i = [ 0 : 2 : angle ] ){
            
            xVal = -1 * curve * cos(i);
            
            yVal = 1 * curve * sin(i);

            translate([xVal,yVal, 0 - ( ( i * m ) / slopeCompensation ) ]) rotate([ 0 , 0 , 360 - i ]) rail(1);

        }
    
    }
    

   translate([0,50 * cos( gradient ) , 50 * sin( gradient  ) ])vChip(-15,0);
    
}


module lTurn(angle){

    
    slopeCompensation = 2.0 ; // 360 / 180
    
    m = -1.0 * tan(gradient);
 

    translate([ 0 - curve ,50 * cos( gradient ) , 50 * sin( gradient  ) ]){

    
        for ( i = [ 0 : 2 : angle ] ){
            
            xVal = 1 * curve * cos(i);
            
            yVal = 1 * curve * sin(i);

            translate([xVal,yVal, 0 - ( ( i * m ) / slopeCompensation ) ]) rotate([ 0 , 0 , i ]) rail(1);

        }
    
    }
    

   translate([0,50 * cos( gradient ) , 50 * sin( gradient  ) ])vChip(-15,0);
    
}



module left(){
    
    lTurn(90);
    
}

module right(){
    
    rTurn(90);
    
}

    

module forward(len){
    
    rotate([ gradient , 0 , 0 ] ) rail(len);
    
    
}



module turn(angle){
    
    if ( angle >= 0.0 ){
        
        lTurn(angle);
         
    }else{
        
        rTurn(angle * -1.00 );
    }
    
    
    
}

/****************************************************/


gradient = -5;

curve = 15;

forward(50);

turn(-930);

cyl = 11;

difference(){
    translate([15,50,-50]) cylinder(50,cyl,cyl);
    translate([15,50,-55]) cylinder(60,cyl - 1,cyl - 1 );
    
}

//left();

//right();

//uTurn();

//rTurn(720);

//lTurn(720);





// End of shoot.scad
