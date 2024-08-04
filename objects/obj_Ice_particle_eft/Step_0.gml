/// @description Insert description here
// You can write your code in this editor


image_angle += 3
vSpeed += 0.2;
if y > global.cameraX + oCamera.view_height / 2 {
	instance_destroy();	
}

y += vSpeed;
x += hSpeed;