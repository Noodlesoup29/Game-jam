/// @description Insert description here
// You can write your code in this editor

switch currentState {

	case enemy_states.idle:
		
		if timer > 0 {
			timer--;	
		} else {
			vSpeed = -heightJump;
			currentState = enemy_states.attack;	
		}
		
	break;
	
	case enemy_states.attack:
	
		y += vSpeed;
		vSpeed += 0.15;
		
		if vSpeed > 0 {
			image_yscale = -1;
		} else {
			image_yscale = 1;
		}
		
		if y + 1 > ogY {
			y = ogY;
			timer = maxTimer;
			currentState = enemy_states.idle;
		}
	
	break;
	
	case enemy_states.death:
	
	break;
	
}