/// @description Insert description here
// You can write your code in this editor

// Inherit the parent event
event_inherited();

var tarIns_ = obj_Ice_cube;

switch currentState {

	case enemy_states.idle:
		
		if collision_rectangle(leftBound,bbox_top,rightBound,bottomBound,tarIns_,false,true) != noone {
			currentState = enemy_states.attack;
		}
		
	break;
	
	case enemy_states.attack:
		
		if collision_rectangle(leftBound,bbox_top,rightBound,bottomBound,tarIns_,false,true) == noone {
			currentState = enemy_states.idle;
		}
		
		if shootTimer > 0 {
			shootTimer--;	
		} else {
			
			instance_create_depth(x,bbox_bottom - 10,depth-1, obj_Spider_ball);
			
			shootTimer = shootTimerMax;
		}
		
	break;
	
	case enemy_states.death:
		
		enemyDie()
		
	break;
	
}