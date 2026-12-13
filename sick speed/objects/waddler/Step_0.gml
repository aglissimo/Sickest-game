angle = arctan2(player_obj.y-y, player_obj.x-x)
alive += 1
x += velocity*cos(angle)
y += velocity*sin(angle)