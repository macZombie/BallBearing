# trig.rb


def degToRad(value)
	
	value = value * ( Math::PI / 180.00 )
	
	return value
	
end

def radToDeg(value)
	
	value = value * ( 180.00 / Math::PI )
	
	return(value)
	
end

	
	
def sin(deg)
	
	value = Math.sin(degToRad(deg))
	
	return value
	
end


def cos(deg)
	
	value = Math.cos(degToRad(deg))
	
	return value
	
end


def tan(deg)
	
	value = Math.tan(degToRad(deg))
	
	return value
	
end




def asin(value)
	
	
	if ( value > 1.00 )
		value = 1.00
	end
	
	if ( value < -1.00 )
		value = -1.00
	end

	result = radToDeg(Math.asin(value))
	
	return result
	
end


def acos(value)
	
	if ( value > 1.00 )
		value = 1.00
	end
	
	if ( value < -1.00 )
		value = -1.00
	end
	
	result = radToDeg(Math.acos(value))
	
	return result
	
end

def atan(value)
	
	if ( value > 1000000 )
		value = 1000000
	end
	
	if ( value < -1000000 )
		value = -1000000
	end
	
	
	result = radToDeg(Math.atan(value))
	
	return result
	
end


