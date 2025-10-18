#!/usr/bin/ruby
#File: oldVector.rb



class Vector

	@originX
	@originY
	@originZ
	
	@x
	@y
	@z
	
	@radius
	@theta
	@phi
	
	###########################
	
	@direction
	@gradient
	
	###########################
	
	@tightness # the tightness of a curve
	
	###########################

        def initialize()
		
		@originX = 0		
		@originY = 0
		@originZ = 0
		
		@x = 0
		@y = 0
		@z = 0

		@radius = 0
		@theta = 0
		@phi = 0
		
		@x = 0
		@y = 0
		@z = 0
		
		@direction = 0
		@gradient = 0
		
		@tightness = 0.25
		
                return
        end
	
	
	def reset
		
		@originX = 0		
		@originY = 0
		@originZ = 0
		
		@x = 0
		@y = 0
		@z = 0

		@radius = 0
		@theta = 0
		@phi = 0
		
		@x = 0
		@y = 0
		@z = 0
		
		@direction = 0
		@gradient = 0
		
		@tightness = 0.25
		
		return
	end
	
	def tell
		
		print "\nrad = ",@radius.to_s[0...6]," grad = ",@gradient.to_s[0...6]," dir =  ",@direction.to_s[0...6]," origin = [ ",@originX.to_s[0...6]," , ",@originY.to_s[0...6]," , ",@originZ.to_s[0...6]," ] vector = [ ",@x.to_s[0...6]," , ",@y.to_s[0...6]," , ",@z.to_s[0...6]," ] radius = ",@radius.to_s[0...6]," theta = ",@theta.to_s[0...6]," phi = ",@phi.to_s[0...6] 
		
		return
	end
	

	
	def setOrigin(a,b,c)
		
		@originX = a
		@originY = b
		@originZ = c
		return
		
	end
	
	def set(x,y,z)
		
		@x = x
		@y = y
		@z = z
		return
	end
	
	
	def makePolar

		@radius = Math.sqrt(  @x**2 + @y**2 + @z**2    ) 
		
		@theta = acos( @z / @radius)
		
		
		
		denominator = @radius * sin(@theta) 
		
		if ( denominator != 0 )
		
			@phi = asin(@y / ( @radius* sin(@theta) ) )
			
		else
			
			@phi = 90
			
		end
		
		#if ( @stopVertex[0] < 0.0 )
			
		#	@phi = 180.0 - @phi
			
		#end
		
		
		
		return
	end
	
	
	def makeRectangular
		
		@theta = 90 - @gradient
		
		#print "\ntheta = ",@theta
		#print "\ngradient = ",@gradient
		
		@phi = @direction + 90
		
		@x = ( @radius * sin(@theta) ) * cos(@phi)
		@y = (  @radius * sin(@phi)  * sin(@theta) )
		@z = @radius * cos(@theta)
		
		#print "\n z = ",@z
		
		return
	end
	


	
	
	def plot
		
		aS = fmt(@originX)
		bS = fmt(@originY)
		cS = fmt(@originZ)
		dS = fmt(@x)
		eS = fmt(@y)
		fS = fmt(@z)
		
		radiusS = fmt(@radius)
		thetaS = fmt(@theta)
		phiS = fmt(@phi)
		

		
		if (thetaS.eql?("NaN") )
			
			print "\ntheta!"
			thetaS = "90"
			
		end
		
		
		if (phiS.eql?("NaN") )
			
			print "\nphi!"
			phiS = "90"
			
		end
	
	
		template = ERB.new %q{translate([  <%=aS%> , <%=bS%> , <%=cS%> ])  rotate([ 0 ,<%=thetaS%> , <%=phiS%>  ]) rail( <%=radiusS%> );}



		outputString = template.result(binding)

		$outputFile.append(outputString)
		
		
		@originX = @originX + @x
		@originY = @originY + @y
		@originZ = @originZ + @z
		
		
		return
		
	end


########################################
	
	def rad(value)
		@radius = value
		return
	end
	
	def grad(value)
		#@gradient = 90 - value
		@gradient = value
		return
	end
	
	
	def dir(value)
		#@direction = value + 90
		@direction = value
		return
	end
	
	
	def left
		#@direction = @direction + 90
		self.turn(90)
		return
	end
	
	def right
		#@direction = @direction - 90
		self.turn(-90)
		return
	end
	
	def go
		
		makeRectangular
		
		plot

		return
	end
	
	
	def setTightness(value)
		@tightness = value
		return
	end
	
	
	
	def getTightness
		value = @tightness
		return value
	end
	
	
	
	
	
########################################




def turn(angle)
	
	#print "\n\ndirection was ",@direction
	
	tempDirection = @direction
	
	tempRadius = @radius
	
	
	self.rad(@tightness )
	
	step = 1
	

	if ( angle >= 0.0 )
		
		startAngle = tempDirection
		
		stopAngle = tempDirection + angle

		i = startAngle
	
		loop do
		
		
			self.dir(i)
		
			self.makeRectangular
		
			self.plot
		
			i = i + step
		
		
			if ( i >= stopAngle )
				break
			end
		
		
		end
	
		
	
	else
		
		startAngle = tempDirection
		
		stopAngle = tempDirection + angle

		i = startAngle
	
		loop do
		
		
			self.dir(i)
		
			self.makeRectangular
		
			self.plot
		
			i = i - step
		
		
			if ( i <= stopAngle )
				break
			end
		
		
		end
	
		
	end
	



	@direction = tempDirection + angle
	
	@radius = tempRadius
	
	#print "\ndirection is now ",@direction
	
	return
	
end

########################################

end # of class file


