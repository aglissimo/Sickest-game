for (var i = 0; i < array_length(timer); i++)
{
	timer[i] -= 1
}
var distance = distance_to_object(player_obj)
if timer[1] <= 0
{
	repeat 5
	{
		angle = arctan2(player_obj.y-y, player_obj.x-x)+random_range(-30*pi, 30*pi)/distance
		instance_create_depth(x, y, depth, bomb_obj, {angle : angle, distance : distance*random_range(0.85, 1.15)})
		timer[1] = timer_max[1]
	}
}
if timer[0] <= 0
{
	angle = arctan2(player_obj.y-y, player_obj.x-x)-pi/6
	repeat 10
	{
		instance_create_depth(x, y, depth, projectile_obj, {angle : angle, distance : distance})
		timer[0] = timer_max[0]
		angle += pi/30
	}
}
if healthy < 0
{
	instance_destroy(self)
}