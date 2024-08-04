/// @description Insert description here
// You can write your code in this editor

fallDownTimer--;
lifeTime--;

if lifeTime < 0 {
	image_alpha*= .96;
	
	if image_alpha - 0.01 <= 0 {
		instance_destroy();
	}
	
}

if vSpeed == 0 and aerial == false{
	hSpeed *= 0.95;
}

if aerial {
	if vSpeed < 7 and fallDownTimer < 0 {
		vSpeed += 0.2;	
	} else {
		vSpeed += 0.1;	
	}		
}

if !(hSpeed == 0 and vSpeed == 0) {
CollisionsIceCube("Collisions_ti");

x += hSpeed;
y += vSpeed;
}