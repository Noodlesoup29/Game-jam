/// @description Insert description here
// You can write your code in this editor

// Inherit the parent event
event_inherited();

mask_index = spr_Bunny_idle;

var tarIns_ = obj_Ice_cube;

switch currentState {

	case enemy_states.idle:
	
		x += hSpeed;
		y += vSpeed;
		
		if collision_rectangle(leftBound,ogY,rightBound,bbox_top - 50,tarIns_,false,true) != noone {
			hSpeed = 0;
			image_index = 0;
			currentState = enemy_states.attack;
		}
		
		if y < ogY {
			vSpeed += grav;	
		} else {
			y = ogY;
			vSpeed = 0;
		}
	
		if traversing {
			
			sprite_index = spr_Bunny_walk;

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
			
			timer = wanderTimer;
			
		} else {
			
			hSpeed = lerp(hSpeed, 0, 0.2);
			
			if timer > 0 {
				timer--;	
				sprite_index = spr_Bunny_idle;
			} else {
				
				directionRight = !directionRight;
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
		
		jumped = false;
	
	break;
	
	case enemy_states.attack:
	
		if collision_rectangle(leftBound,ogY,rightBound,bbox_top - 50,tarIns_,false,true) == noone {
			timer = 60;
			traversing = false;
			hSpeed = 0;
			currentState = enemy_states.idle;
		}
		
		sprite_index = spr_Bunny_jump;
		
		if jumped == false {
			
			if x > obj_Ice_cube.x {
				image_xscale = -1;	
			} else {
				image_xscale = 1;
			}
			
			if image_index > 5 {
				vSpeed = -5;
				
				var minRange = 10;
				var maxRange = 40;
				
				var dist_ = (tarIns_.x - x);
				var trueDist = (dist_ > 0) ? clamp(dist_, minRange,maxRange) : clamp(dist_, -minRange, -maxRange)
				var grav_ = grav;
				
				hSpeed = trueDist / quadraticEquation(grav_, vSpeed, trueDist);
				
				jumped = true;	
			}
			
		} else {
			
			y += vSpeed;
			x += hSpeed;
			
			vSpeed += grav;
			
			if image_index > image_number - 1 {
				image_index = 6;	
			}
			
			if y >= ogY {
				y = ogY
				hSpeed = 0;
				vSpeed = 0;
				currentState = enemy_states.idle;
			}
			
		}
	
	break;
	
	case enemy_states.death:
	
		enemyDie();
	
	break;
	
}