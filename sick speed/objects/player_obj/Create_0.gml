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
#macro turn_deceleration power(acceleration, 1.2)*power(velocity, 0.6)/5
#macro air_resistance power(velocity*0.5, 2)/500

damage = 0
//parry power = pp
parry_power = 0
//various states to understand what the player is doing, [state id, time left]
//state numbers 0 = normal, 1 = parrying
state = [0, infinity]


i_frames = 0
i_frames_max = 20