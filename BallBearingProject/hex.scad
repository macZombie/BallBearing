module hex(h,f){


    r = ( f / 0.866 ) / 2 ; // sin 60


    difference(){

        translate([0,0,0]) cylinder(h,r,r);

        for ( i = [ 0: 60 : 360 ] ){

            x = r * cos(i);

            y = r * sin(i);


            translate([x,y,-0.1]) rotate([0,0,i + 30]) cube([5,r,h + 0.2]);

        }


    }




}
