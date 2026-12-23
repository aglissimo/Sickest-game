var distance_from_body = sprite_width/2
var sprite = waddler_eyes_sp
var step_height = 15
if angle > 0 and angle < pi
{
	draw_sprite(waddler_circle_sp, 0, x, y)
	draw_sprite_pos(sprite, 0, x-sprite_get_width(sprite)/2*sin(angle)+distance_from_body*cos(angle), y-sprite_get_height(sprite)/2+distance_from_body*global.visualization_angle*sin(angle), x+sprite_get_width(sprite)/2*sin(angle)+distance_from_body*cos(angle), y-sprite_get_height(sprite)/2+distance_from_body*global.visualization_angle*sin(angle), x+sprite_get_width(sprite)/2*sin(angle)+distance_from_body*cos(angle), y+sprite_get_height(sprite)/2+distance_from_body*global.visualization_angle*sin(angle), x-sprite_get_width(sprite)/2*sin(angle)+distance_from_body*cos(angle), y+sprite_get_height(sprite)/2+distance_from_body*global.visualization_angle*sin(angle), 1)
	draw_sprite(waddler_legs_sp, 0, x-20*sin(angle)+distance_from_body*cos(angle), y+distance_from_body+distance_from_body*global.visualization_angle*sin(angle)+abs(step_height*cos(alive/5)))
	draw_sprite(waddler_legs_sp, 0, x+20*sin(angle)+distance_from_body*cos(angle), y+distance_from_body+distance_from_body*global.visualization_angle*sin(angle)+abs(step_height*sin(alive/5)))
}
else
{
	draw_sprite_pos(sprite, 0, x-sprite_get_width(sprite)/2*sin(angle)+distance_from_body*cos(angle), y-sprite_get_height(sprite)/2+distance_from_body*global.visualization_angle*sin(angle), x+sprite_get_width(sprite)/2*sin(angle)+distance_from_body*cos(angle), y-sprite_get_height(sprite)/2+distance_from_body*global.visualization_angle*sin(angle), x+sprite_get_width(sprite)/2*sin(angle)+distance_from_body*cos(angle), y+sprite_get_height(sprite)/2+distance_from_body*global.visualization_angle*sin(angle), x-sprite_get_width(sprite)/2*sin(angle)+distance_from_body*cos(angle), y+sprite_get_height(sprite)/2+distance_from_body*global.visualization_angle*sin(angle), 1)
	draw_sprite(waddler_legs_sp, 0, x-20*sin(angle)+distance_from_body*cos(angle), y+distance_from_body+distance_from_body*global.visualization_angle*sin(angle)+abs(step_height*cos(alive/5)))
	draw_sprite(waddler_legs_sp, 0, x+20*sin(angle)+distance_from_body*cos(angle), y+distance_from_body+distance_from_body*global.visualization_angle*sin(angle)+abs(step_height*sin(alive/5)))
	draw_sprite(waddler_circle_sp, 0, x, y)
}