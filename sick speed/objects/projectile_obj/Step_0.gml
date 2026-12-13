x += velocity*cos(angle)
y += velocity*sin(angle)
if collision_point(x, y, layer_tilemap_get_id("walls"), false, true)
{
	instance_destroy(self)
}