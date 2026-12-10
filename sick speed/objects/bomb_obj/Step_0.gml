timer += 1
var velocity = distance*power(8, timer-1)/power(9, timer)
x += velocity*cos(angle)
y += velocity*sin(angle)
if collision_point(x, y, layer_tilemap_get_id("walls"), false, true) or timer >= 14400/global.bpm
{
	instance_destroy(self)
}