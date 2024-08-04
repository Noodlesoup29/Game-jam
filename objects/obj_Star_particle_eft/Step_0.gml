/// @description Insert description here
// You can write your code in this editor

timer--;

y+=vSpeed;
x+=hSpeed;

vSpeed += .1;

if timer < 0 {

	image_alpha *= .95;
	
	if image_alpha - 0.01 <= 0 {
		instance_destroy()	
	}
	
}