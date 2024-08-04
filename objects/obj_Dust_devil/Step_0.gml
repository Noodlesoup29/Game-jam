/// @description Insert description here
// You can write your code in this editor

// Inherit the parent event
event_inherited();

switch currentState {

	case enemy_states.attack:
		
		if x > rightBound {
			image_xscale = -1;
			hSpeed = -2;
		}
		
		if x < leftBound {
			image_xscale = 1;
			hSpeed = 2;
		}
		
		if y >= ogY {
			vSpeed = -3;	
		}
		
		vSpeed += 0.1;
		
		x += hSpeed;
		y += vSpeed;
		
		createOnce = true;
		
	break;
	
	case enemy_states.death:
		
		enemyDie()
		
	break;
	
}