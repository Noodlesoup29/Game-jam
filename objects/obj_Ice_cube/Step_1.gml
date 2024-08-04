/// @description Insert description here
// You can write your code in this editor
var keyLeft = keyboard_check(ord("A"));
var keyRight = keyboard_check(ord("D"));
//var keyUp = keyboard_check(ord("W"));
//var keyDown = keyboard_check(ord("S"));
//var keySpace = keyboard_check_pressed(vk_space);
//var keySpaceHold = keyboard_check(vk_space);

switch playerState {

	case player_states.walking:
		
		if global.midTransition == false{
			#region MOVEMENT CODE
			mask_index = mySprites.idle;
			
			if hSpeed > 0 {
				image_xscale = 1;	
			} else if hSpeed < 0 {
				image_xscale = -1;
			}

			if (keyRight - keyLeft) == 0 {
				if slideBoost {
					momentum = (slideSpeed * sign(hSpeed)) + (-sign(hSpeed));
				} else {
					momentum = lerp(momentum, 0, accelerationAmt);
				}
			} else if (keyRight - keyLeft) == -1 {
				momentum = lerp(momentum, -maxSpeed, accelerationAmt);
			} else if (keyRight - keyLeft) == 1 {
				momentum = lerp(momentum, maxSpeed, accelerationAmt);
			}
			
			accelerationAmt = 0.2;

			if abs(momentum) >= 0.01 {
				hSpeed = round(momentum);
			} else {
				hSpeed = momentum * 0;
			}
			#endregion
		}
	
	break;
	
	case player_states.sliding:
	
	
	
	break;
	
	case player_states.death:
	
	break;

}