// Collision with crateObject
vspeed = 0;

global.nomonstersleft = 0;

// Collision with floorObject
jump = 0;

vspeed = 0;

// Collision with flyingeyeObject
playerhealth += -0.1;

// Create
global.money = 0;

instance_create_layer(x + 0, y + 0, "gun", gunObject);

gravity = 0.6;

image_speed = 0;

// Draw End
draw_healthbar(x + -50, y + -60, x + 50, y + -45, playerhealth, $FF000000 & $FFFFFF, $FF0000FF & $FFFFFF, $FF00FF00 & $FFFFFF, 0, (($FF000000>>24) != 0), (($FF000000>>24) != 0));

// A key held
image_xscale = -1;
image_yscale = 1;

hspeed = -6;

image_speed = 1;

// D key held
image_xscale = 1;
image_yscale = 1;

hspeed = 5;

image_speed = 1;

// W key held
if(jump == 0)
{
	jump = 1;

	image_xscale = 1;
	image_yscale = 1;

	vspeed = -15;
}

// Step
var l33973CF1_0;
l33973CF1_0 = keyboard_check_released(ord("A"));
if (l33973CF1_0)
{
	hspeed = 0;

	image_speed = 0;

	sprite_index = playerSprite;
	image_index = 0;
}

var l50BB61BA_0;
l50BB61BA_0 = keyboard_check_released(ord("D"));
if (l50BB61BA_0)
{
	hspeed = 0;

	image_speed = 0;

	sprite_index = playerSprite;
	image_index = 0;
}

if(playerhealth == 0)
{
	room_goto(gameoverRoom);
}
