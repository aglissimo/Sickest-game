//the acceleration when you press space bar
acceleration = 0.7/2
//the speed
velocity = 0
//the angle/direction the player is going
angle = 0
//how fast the player can turn
angularity = pi/50
//you loose a bit of speed by turning, i feel like it makes the game more manageble
//these are macros because the decelaration on turn needs to change based on acceleration and velocity
#macro turn_deceleration acceleration*power(velocity, 0.75)/8
#macro air_resistance power(velocity, 1.4)/200