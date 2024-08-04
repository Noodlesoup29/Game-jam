/// @description Insert description here
// You can write your code in this editor

x += hSpeed;

switch currentState {

	case enemy_states.idle:
		
		if traversing {
			
			if sprite_index == spr_Ant_flip {
				
				if image_index > image_number - 1 {
					sprite_index = spr_Ant_walk;	
				}
				
			} else {
				
				if directionRight {
					hSpeed = lerp(hSpeed, 2, 0.2);	
					
					if x > dest_ {
						traversing = false;
					}
					
				} else {
					hSpeed = lerp(hSpeed, -2, 0.2);
					
					if x < dest_ {
						traversing = false;
					}
					
				}
				
			}
			
			timer = wanderTimer;
			
		} else {
			
			hSpeed = lerp(hSpeed, 0, 0.2);
			
			if timer > 0 {
				timer--;	
				sprite_index = spr_Ant_idle;
			} else {
				
				directionRight = !directionRight;
				sprite_index = spr_Ant_flip;
				image_index = 0;
				
				if directionRight {
					image_xscale = 1
				} else {
					image_xscale = -1;
				}
				
				if directionRight {
					dest_ = rightBound;
				} else {
					dest_ = leftBound;
				}
				
				traversing = true;	
				
			}
			
		}
		
	break;
	
	case enemy_states.death:
		
		enemyDie()
		
	break;
	
}