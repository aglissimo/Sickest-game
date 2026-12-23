var height = 64
var vertex_fr = [x+sprite_get_width(player_top_sp)*sin(angle+pi/4)/sqrt(2), y-sprite_get_width(player_top_sp)*cos(angle+pi/4)/sqrt(2)*global.visualization_angle-height/2]
var vertex_fl = [x+sprite_get_width(player_top_sp)*cos(angle+pi/4)/sqrt(2), y+sprite_get_width(player_top_sp)*sin(angle+pi/4)/sqrt(2)*global.visualization_angle-height/2]
var vertex_bl = [x-sprite_get_width(player_top_sp)*sin(angle+pi/4)/sqrt(2), y+sprite_get_width(player_top_sp)*cos(angle+pi/4)/sqrt(2)*global.visualization_angle-height/2]
var vertex_br = [x-sprite_get_width(player_top_sp)*cos(angle+pi/4)/sqrt(2), y-sprite_get_width(player_top_sp)*sin(angle+pi/4)/sqrt(2)*global.visualization_angle-height/2]


draw_sprite_pos(player_back_sp, 0, vertex_br[0], vertex_br[1], vertex_bl[0], vertex_bl[1], vertex_bl[0], vertex_bl[1]+height, vertex_br[0], vertex_br[1]+height, 1)
if (-pi/2 < angle and angle < pi/2) or (angle < -3*pi/2 or angle > 3*pi/2)
draw_sprite_pos(player_left_sp, 0, vertex_bl[0], vertex_bl[1], vertex_fl[0], vertex_fl[1], vertex_fl[0], vertex_fl[1]+height, vertex_bl[0], vertex_bl[1]+height, 1)
if (pi/2 < angle and angle < 3*pi/2) or (angle < -pi/2 and angle > -3*pi/2)
draw_sprite_pos(player_right_sp, 0, vertex_fr[0], vertex_fr[1], vertex_br[0], vertex_br[1], vertex_br[0], vertex_br[1]+height, vertex_fr[0], vertex_fr[1]+height, 1)
if (0 < angle and angle < pi) or (-2*pi < angle and angle < -pi)
draw_sprite_pos(player_front_sp, 0, vertex_fl[0], vertex_fl[1], vertex_fr[0], vertex_fr[1], vertex_fr[0], vertex_fr[1]+height, vertex_fl[0], vertex_fl[1]+height, 1)
draw_sprite_pos(player_top_sp, 0, vertex_fr[0], vertex_fr[1], vertex_fl[0], vertex_fl[1], vertex_bl[0], vertex_bl[1], vertex_br[0], vertex_br[1], 1)