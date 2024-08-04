/// @description Insert description here
// You can write your code in this editor

if executeFunc {
	myFunc();
	executeFunc = false;
}
image_angle = direction + 90;
if timer > 0 {
	timer--;	
	speed = 0;
} else {
	
	direction = lerp(direction, 270, 0.05);
	speed += 0.1;
}


