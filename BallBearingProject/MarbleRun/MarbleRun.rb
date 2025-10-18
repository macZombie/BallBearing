#File: Space.rb

require 'erb'
require './customFile.rb'
require './vector.rb'
require './trig.rb'
require './misc.rb'

$outputFile




###########################################################


BEGIN { print "\nINFO: Start of ",$PROGRAM_NAME }


doSetup

################################################################################

v = Vector.new()

v.rad(25)
v.grad(-5)
v.go


i = 90

step = 60

loop do
	
	v.turn(i)
	
	v.turn(i * -2.0 )
	
	v.turn(i)
	
	i = i + step
	
	if ( i > 360)
		break
	end
	
end

	
	


################################################################################


=begin


i = 10

step = 20

v.grad(-4)

v.turn(720)

loop do
	
	v.rad(i)
	v.go
	
	v.turn(90)
	v.go
	
	v.turn(90)
	v.go
	
	v.turn(90)
	
	
	
	i = i + step
	
	if ( i >= 100 )
		break
	end
	
	
end


=end


=begin

v.rad(25)
v.dir(0)
v.grad(0)
v.go

v.turn(90)
v.rad(100)
v.go

v.turn(90)
v.rad(50)
v.go

v.turn(90)
v.rad(80)
v.go

=end

=begin

v.turn(-60)


v.turn(90)

v.turn(-90)

v.go

v.turn(90)

v.turn(-90)

#v.setTightness(1)

v.turn(90)

v.turn(-90)

=end

if ( false )

	v.dir(30)
	v.go
	
	v.dir(0)
	v.go
	
	v.dir(-30)
	v.go
	
	v.dir(0)
	v.go
	
	v.dir(90)
	v.go
	
	v.dir(0)
	v.go
	
	v.dir(-90)
	v.go
	
	v.dir(0)
	v.go

end

=begin
v.turn(45)

v.turn(-45)
=end



=begin

v.grad(-5)

v.turn(90)

v.turn(-90)




v.go

v.left
v.go


v.right
v.go

v.rad(25)
v.turn(45)

v.turn(-45)


=begin
v.rad(50)
v.go

v.setTightness(1)

v.turn(60)

v.turn(-60)


v.go

v.turn(720)

v.go


=end

=begin

v.turn(90)

v.rad(0.25)

for i in 0..90 
	v.dir(i)
	v.go
end


	
v.rad(25)	
v.go
	
	
v.rad(1)	
for i in 0..90 
	v.dir( ( i * -1 )  + 90)
	v.go
end

	
	
v.rad(25)	
v.go
	
=end



END { print "\nINFO: End of ",$PROGRAM_NAME,"\n\n" }

