// Collision with bulletObject
if(!(sprite_index  == skeletonShield))
{
	if(!variable_instance_exists(id, "__dnd_health")) __dnd_health = 0;
	__dnd_health += real(-1);
}

if(!variable_instance_exists(id, "__dnd_health")) __dnd_health = 0;
if(__dnd_health == 0)
{
	sprite_index = skeletonDeath;
	image_index = 0;
}

// Collision with playerObject
playerObject.playerhealth += -5;

// Create
__dnd_health = real(50);

interval = 60;

image_speed = 0.5;

image_xscale = -1;
image_yscale = 1;

// Draw End
if(!variable_instance_exists(id, "__dnd_health")) __dnd_health = 0;
draw_healthbar(x + -100, y + -220, x + 100, y + -200, __dnd_health, $FF000000, $FF00FF00 & $FFFFFF, $FF0000FF & $FFFFFF, 0, (($FF000000>>24) != 0), (($FF000000>>24) != 0));

// Step
if(!variable_instance_exists(id, "__dnd_health")) __dnd_health = 0;
if(__dnd_health <= 0)
{
	if(sprite_index == skeletonDeath)
	{
		if(image_index == 3)
		{
			repeat(100)
			{
				instance_create_layer(x + 0, y + -50, "Instances", coinObject);
			}

			instance_destroy();
		}
	}
}

else
{
	if(abs(playerObject.x-x) >= 250)
	{
		if(!(sprite_index == skeletonShield))
		{
			sprite_index = skeletonShield;
			image_index = 0;
		}
	}

	else
	{
		if(sprite_index  == skeletonShield)
		{
			sprite_index = skeletonStanding;
			image_index = 0;
		}

		if(sprite_index  == skeletonStanding )
		{
			if(counter == interval)
			{
				counter = 0;

				interval = floor(random_range(40, 120 + 1));

				sprite_index = skeletonAttacking;
				image_index = 0;
			}

			else
			{
				counter += 1;
			}
		}

		if(sprite_index == skeletonAttacking )
		{
			if(image_index == 7)
			{
				sprite_index = skeletonStanding;
				image_index = 0;
			}
		}
	}
}
