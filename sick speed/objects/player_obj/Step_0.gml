//these are used twice so i store them in a variable
var pressA = keyboard_check(ord("A"))
var pressD = keyboard_check(ord("D"))
//change the direction when you press A or D
if pressA
{
	angle -= angularity
}
if pressD
{
	angle += angularity
}
//slows you down if you are turning
if pressD or pressA
{
	velocity = clamp(velocity-turn_deceleration, 0, infinity)
}
else
{
	velocity -= air_resistance
}
//accelerates you when you press space
if keyboard_check(ord("W"))
{
	velocity += acceleration
}
if keyboard_check_pressed(vk_space)
velocity += 30
//moves you
move_and_collide(velocity*cos(angle), velocity*sin(angle), layer_tilemap_get_id("walls"))








//used for the path
instance_create_depth(x, y, depth, path_obj)