#misc.rb



###########################################################
def genVariables
	
	
	fn = $fn
	
	fnS = fn.to_s

	time1 = Time.new
	
	timeS =  "Current Time : " + time1.inspect



	template = ERB.new %q{// <%=timeS%>
		
$fn = <%=fnS%>;

	
}


	outputString = template.result(binding)

	$outputFile.append(outputString)
	
	return
end



###########################################################

def genCrossSection

	template = ERB.new %q{
	

		
module crossSection(){

   difference(){
       
        translate([0,0]) circle(5);
		
        circle(3.5);
          
        translate([-6,-6]) square([6,12]);
    
   
     }
       
       
}


module rail(length){
    
   
	rotate([0,0,0]){

		linear_extrude(height = length, center = false, convexity = 0, twist = 0 ) crossSection();
        
	}
    
    
    
}



module tRail(x,y,z,gradient,turn,length){

    translate([x,y,z]) rotate([gradient,0,turn]) rail(length);


}

//*********************************************************************************
//*********************************************************************************
//*********************************************************************************
//*********************************************************************************
//*********************************************************************************



	
}


	outputString = template.result(binding)

	$outputFile.append(outputString)
	
	return
end

###########################################################

def fmt(number)
	myString = number.to_s
	return myString
end

###########################################################

def doSetup
	
	
	outputFileName = "marbleRun.scad"
	
	$fn = 16
	
	$outputFile = CustomFile.new(outputFileName,"Automatically generated OpenSCAD file")
	
	$outputFile.create
	
	myString = "// " + outputFileName + " - " + $outputFile.getDescription
	
	$outputFile.append(myString)
	
	genVariables
	
	genCrossSection
	
	
	
	return
end

