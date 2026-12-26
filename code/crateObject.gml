// Collision with bulletObject
image_index += 1;

if(image_index == 3)
{
	instance_destroy();

	instance_create_layer(x + 0, y + 0, "Instances", skeletonbossobject);
}

// Create
image_speed = 0;
