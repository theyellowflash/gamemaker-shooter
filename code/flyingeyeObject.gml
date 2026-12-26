// Collision with bulletObject
eyehealth += -10;

if(eyehealth <= 0)
{
	if(death == 0)
	{
		death = 1;

		eyehealth = 0;

		if(!variable_instance_exists(id, "__dnd_score")) __dnd_score = 0;
		__dnd_score += real(100);

		speed = 0;

		vspeed = 5;

		global.nomonstersleft += -1;

		repeat(irandom_range(1,10))
		{
			instance_create_layer(x + 0, y + 0, "Instances", coinObject);
		}

		instance_destroy();
	}
}

// Create
eyehealth = 100;

image_speed = 1;

speed = 2;

image_xscale = -1;
image_yscale = 1;

// Draw End
draw_healthbar(x + -50, y + -60, x + 50, y + -45, eyehealth, $FF000000 & $FFFFFF, $FF00FF00 & $FFFFFF, $FF0000FF & $FFFFFF, 0, (($FF000000>>24) != 0), (($FF000000>>24) != 0));

// Step
if(eyehealth > 0)
{
	direction = point_direction(x, y, playerObject.x, playerObject.y);
}
