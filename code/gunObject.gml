// Create
image_speed = 0;

// Left mouse held
image_speed = 1;

bulletinterval += 1;

if(bulletinterval == 5)
{
	audio_play_sound(shootingSound, 0, 0);

	bulletinterval  = 0;

	instance_create_layer(x + 0, y + 0, "bullet", bulletObject);
}

// Left mouse released (anywhere)
image_speed = 0;

sprite_index = gunSprite;
image_index = 0;

// Step
x = playerObject.x+10;
y = playerObject.y+20;

direction = point_direction(x, y, mouse_x, mouse_y);

image_angle = direction;

image_xscale = 1;
image_yscale = 1;

if(image_angle >= 90)
{
	image_xscale = 1;
	image_yscale = -1;
}

if(image_angle >= 270)
{
	image_xscale = 1;
	image_yscale = 1;
}
