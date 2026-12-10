timer -= 1
var distance = distance_to_object(player_obj)
if timer <= 0 and distance<2000
{
	angle = arctan2(player_obj.y-y, player_obj.x-x)
	instance_create_depth(x, y, depth, bomb_obj, {angle : angle, distance : distance})
	timer = timer_max
}
if healthy < 0
{
	instance_destroy(self)
}