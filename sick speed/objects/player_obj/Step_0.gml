i_frames -= 1
state[1] -= 1
angle = angle mod (2*pi)
if state[1] < 0
{
	if state[0] == 2
	{
		damage += 1
	}
	state = [0, infinity]
}

if state[0] == 0 or state[0] == 2
{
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
}
else if state[0] == 1
{
	velocity = clamp(velocity-turn_deceleration, 0, infinity)
}

var grace = false
if mouse_check_button(mb_left)
{
	if state[0] == 2
	grace = true
	state = [1, 3600/global.bpm]
}


//moves you
move_and_collide(velocity*cos(angle), velocity*sin(angle), layer_tilemap_get_id("walls"))
var collision_boost = 1
if state[0] == 1
{
	collision_boost = 2.5
}

var hitty = collision_rectangle(x-sprite_width/2*collision_boost, y-sprite_height/2*collision_boost, x+sprite_width/2*collision_boost, y+sprite_height/2*collision_boost, hazard_parent, false, true)
if hitty 
{
	if state[0] == 0 and i_frames < 0
	{
		instance_destroy(hitty)
		i_frames = i_frames_max
		state = [2, 0]
	}
	if state[0] == 1 or grace
	{
		instance_destroy(hitty)
		state = [0, infinity]
		i_frames = i_frames_max*3
		velocity += 20
	}
}
var attacky = collision_rectangle(x-sprite_width*2, y-sprite_height*2, x+sprite_width*2, y+sprite_height*2, enemy_parent, false, true)
if attacky
{
	attacky.healthy -= velocity
}


//used for the path
instance_create_depth(x, y, depth, path_obj)