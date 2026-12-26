// Create
global.nomonstersleft = noofmonster;

// Step
counter += 1;

if(noofmonster > 0)
{
	if(counter == interval)
	{
		var randomx = random_range(-400, 400);

		counter = 0;

		instance_create_layer(x + randomx, y + 0, "Instances", flyingeyeObject);

		interval = floor(random_range(60, 120 + 1));

		noofmonster += -1;
	}
}

else
{
	if(global.nomonstersleft == 0)
	{
		instance_create_layer( 1472, 448, "Instances", portalobject);
	}
}
