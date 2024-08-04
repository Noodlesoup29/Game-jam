/// @description Insert description here
// You can write your code in this editor

if setValues {
	
	mySprite = follow.sprite_index;
	myIndex = follow.image_index;
	
	setValues = false;
	
}

if timer > 0 {
	timer--;	
} else {
	
	image_alpha *= .9;
	
	if image_alpha <= 0 {
		instance_destroy();	
	}
	
}