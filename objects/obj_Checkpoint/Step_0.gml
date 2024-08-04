/// @description Insert description here
// You can write your code in this editor


if activated {
	
	if deploy {
		
		if global.midTransition == false {
			for(var i = 0; i < 10; i++) {
				instance_create_depth(x,y - 32,depth - 1, obj_Star_particle_eft)	
			}
		}
		
		deploy = false
	}
	
	if image_index < image_number - 1 {
		image_speed = 1
	} else {
		image_speed = 0;
		image_index = image_number - 1;
	}
	
}