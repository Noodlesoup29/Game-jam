/// @description Insert description here
// You can write your code in this editor

var keyLeft = keyboard_check(ord("A"));
var keyRight = keyboard_check(ord("D"));
var keyDown = keyboard_check(ord("S"));
var keyUp = keyboard_check(ord("W")) or keyboard_check(vk_space);
var keyE = keyboard_check(ord("E"));
var mouseRight = mouse_check_button(mb_right)
var mouseLeft = mouse_check_button_pressed(mb_left);
var mouseLeftHold = keyboard_check(vk_space);
var keyUpPressed = keyboard_check_pressed(ord("W")) or keyboard_check_pressed(vk_space);
var keyRPressed = keyboard_check_pressed(ord("R"))
var mouseRightPressed = mouse_check_button_pressed(mb_right);

var middlePoint = y - (bbox_bottom - bbox_top) / 2;

Collisions("Collisions_ti");

x += hSpeed;
y += vSpeed;

var mouseDirec_ = point_direction(x,middlePoint,oCursor.x,oCursor.y);
var mouseDistX = point_distance(x,middlePoint,oCursor.x,y) / (point_distance(x,middlePoint,oCursor.x,y) / 2);
var mouseDistY = point_distance(x,middlePoint,x,oCursor.y) / (point_distance(x,middlePoint,x,oCursor.y) / 4);

if global.midTransition == false and global.tutorial == true{
	
	if (y > (global.cameraY + (oCamera.view_height / 2))) {
		playerState = player_states.death;	
	}
	
	if saltMeter > 0 {
		saltMeter--;	
	}
	
	if heatMeter < heatMeterMax{
		if saltMeter <= 0 and playerState != player_states.death {
			//heatMeter++;	
		}
	} else {
		playerState = player_states.death;	
	}
	
	if keyRPressed {
		playerState = player_states.death;	
	}
	
	if keyboard_check_pressed(ord("G")) {
		resetTimer();
		playerState = player_states.death;	
		
		global.checkPointData = {

			myRoom : rm_1Bedroom,
			myX : 0,
			myY : 0,
	
		}
		
		transitionStart(rm_1Bedroom,Trans_in,Trans_out);
	}
	
}

if global.tutorial == false {
	if x > (global.cameraX + (oCamera.view_width) / 2) or x < global.cameraX - (oCamera.view_width) / 2{
		with oTutorialManager {
			global.tutorial = true;
			instance_destroy();
			instance_destroy(myTextbox);
			oCamera.cameraTypeLock = typeOfCameraLock.playerLock;	
		}
	}
}

if hSpeed >= 5 {
	if slideDashEftTimer {
		slideDashEftTimer--;	
	} else {
			
		createDashEffect(obj_Dash_eft, 10);
			
		slideDashEftTimer = 5;
	}	
}

switch playerState {

	case player_states.walking:
	
		var movingHorizontal_ = (keyRight - keyLeft != 0);
		var movingVertical_ = (keyRight - keyLeft != 0);
		
		if global.midTransition == false {
			
			throwIce(middlePoint,mouseDistX,mouseDistY, mouseDirec_);
	
			#region HORIZONTAL MOVE CODE
			if throwingIce == false {
				if movingHorizontal_{
					sprite_index = mySprites.walk;
					
					if !aerial and vSpeed == 0 {
						if stepTimer > 0 {
							stepTimer--	
						} else {
							createEffectStill(obj_Still_effect, spr_Walking_eft, .95, 10);
							stepTimer = 10;
						}
					}
					
				} else {
					sprite_index = mySprites.idle;
				}	
			}
			#endregion
		
			#region JUMP CODE
			
				#region Buffer Jump Code (space)
				if keyUp {
				
					if bufferJumpCheck {
						bufferJumpTime++;
						if bufferJumpTime > 5 {
							bufferJumpCheck = 0;	
						}
					} else {
						bufferJumpTime = 0;	
					}
				
				} else {
					bufferJumpCheck = true;
					bufferJumpTime = 0;
				}
				#endregion
				
				#region Buffer Jump Code (mb right)
				if mouseRight {
				
					if bufferJumpCheckShift {
						bufferJumpTimeShift++;
						if bufferJumpTimeShift > 5 {
							bufferJumpCheckShift = 0;	
						}
					} else {
						bufferJumpTimeShift = 0;	
					}
				
				} else {
					bufferJumpCheckShift = true;
					bufferJumpTimeShift = 0;
				}
				#endregion
			
			if aerial {
	
				coyoteTime--;
	
				if vSpeed < 9 {
					vSpeed += gravAmt;	
				}
	
				if coyoteTime > 0 {
					if keyUp or (bufferJumpTime > 0){
						audio_play_sound(snd_Jump,1,false);
						image_index = 0;
						aerial = true;
						vSpeed = jumpAmt;	
						coyoteTime = 0;
					}	
				} 
	
				if keyUp {
					if vSpeed < 0 {
						gravAmt = maxGrav * 0.5;	
					} else {
						gravAmt = maxGrav;
					}
				} else {
					if vSpeed < 0 {
						gravAmt = maxGrav * 1.5;
					} else {
						gravAmt = maxGrav;
					}
				}
	
			} else {
				coyoteTime = coyoteTimeMax;
				gravAmt = maxGrav;
				if (keyUpPressed or (bufferJumpTime > 0)) {
					instance_create_depth(x,y,depth-1,obj_Jump_eft);
					image_index = 0;
					aerial = true;
					vSpeed = jumpAmt;	
				}
			}
		
			#endregion
		}
		
		#region AERIAL CODE
			if aerial or vSpeed != 0{
				
				if throwingIce == false {
					if vSpeed > 0 {
						sprite_index = mySprites.fall;	
					} else {
						sprite_index = mySprites.jump;
					}
				}

			} else {
				slideBoost = false;	
			}
		#endregion
		
		#region SLIDE CODE
			
			if slideTimerCooldown > 0 {
				slideTimerCooldown--;
			}
			
			if vSpeed == 0 and aerial == false {
				slideBonusTimer--;
			}	
			
			if movingHorizontal_ and aerial == true { slideBonusTimer = 0 }
		
			if (mouseRightPressed or bufferJumpTimeShift > 0)and (slideTimerCooldown <= 0 or (slideBonusTimer <= 10 and slideBonusTimer > 0)) and global.midTransition == false{
			
				hSpeed = sign(hSpeed) * 2 + (hSpeed / 2);
				vSpeed = -4;
				slideTimer = slideTimerMax;
				landed = false;
				image_index = 0;
				audio_play_sound(snd_Slidestart,1,false);
			
				playerState = player_states.sliding;
			
				slideTimerCooldown = slideTimerCooldownMax;
			
			}
		
		#endregion
		
	break;

	case player_states.sliding:
		
		
		if global.tutorial == false {
			if x > (global.cameraX + (oCamera.view_width) / 2) - 30 or x < global.cameraX - ((oCamera.view_width) / 2) + 30{
				sprite_index = mySprites.jump;
				vSpeed = -2;
				hSpeed = 0;
				playerState = player_states.walking;
			}
		}
		
	
		if landed == false {
			sprite_index = mySprites.slide_ini;	
			
			slideEft = true;
			
		} else {
			
			if slideEft {
				
				for (var i = 0; i < 4; i++) {
					instance_create_depth(x + random_range(-10,1),y - 10,depth + 1, obj_Ice_particle_eft)
				}
				
				audio_play_sound(snd_Slideskid,1,false);
				instance_create_depth(x,y - 10,depth + 1, obj_Spin_start_eft)
				slideEft = false;
			}
			
			if !aerial and vSpeed == 0 {
				if stepTimer > 0 {
					stepTimer--	
				} else {
					var eft_ = createEffectStill(obj_Still_effect, spr_Walking_eft, .95, 10);
					eft_.image_xscale += random_range(0,0.5);
					eft_.image_yscale = eft_.image_xscale
					stepTimer = 2;
				}
			}
			
			if slideTimer < 30 {
				if oneTime {
					audio_play_sound(snd_SlideEnd_normal_skid,1,false);
					image_index = 0;
					oneTime = false;
				}
				sprite_index = mySprites.slide_end;
			} else {
				oneTime = true;
				sprite_index = mySprites.slide;	
			}
			
		}
		
		throwIce(middlePoint,mouseDistX,mouseDistY, mouseDirec_);
	
		if vSpeed == 0 and aerial == false {
			
			landed = true;	
			hSpeed = sign(image_xscale) * slideSpeed;
			
			slideTimer--;
			
			if slideEftTimer > 0 {
				slideEftTimer--;	
			} else {
				instance_create_depth(x,y + 1,depth+1, obj_Slide_eft);
				slideEftTimer = 2;
			}
			
			if keyUpPressed {
				sprite_index = mySprites.jump;
				vSpeed = jumpAmt / 2;
				slideBoost = true;
				audio_play_sound(snd_Slidejump,1,false);
				instance_create_depth(x,y,depth-1, obj_Jump_eft, {sprite_index : spr_Slide_end_eft});
				playerState = player_states.walking;	
				slideBonusTimer = 10;
			}
			
			if slideTimer < 0 {
				
				audio_play_sound(snd_SlideEnd_normal_jump,1,false);
				sprite_index = mySprites.jump;
				vSpeed = -2;
				instance_create_depth(x,y,depth-1, obj_Jump_eft, {sprite_index : spr_Slide_end_eft});
				playerState = player_states.walking;
				
			}
			
		}
		
		if hSpeed == 0 and landed{
			sprite_index = mySprites.jump;
			vSpeed = -2;
			instance_create_depth(x,y,depth-1, obj_Jump_eft, {sprite_index : spr_Slide_end_eft});
			playerState = player_states.walking;
		}
		
		if aerial {
			vSpeed += gravAmt;	
		}
	
	break;
	
	case player_states.hurt:
	
		
	
	break;
	
	case player_states.death:
		
		hSpeed = 0;
		vSpeed = 0;
		
		image_speed = 1;
		
		sprite_index = mySprites.death;
		
		if deathSnd {
			audio_play_sound(snd_Death,1,false);
			deathSnd = false;
		}
		
		if image_index >= 10 {
			visible = false;
			
			if createDrops {
			
				for(var i = 0; i < 10; i++) {
			
					var inst_ = createEffectExt(obj_Effect_ext, random_range(1,3), random_range(270 - 45,270 + 45), 1, 1, spr_Water_particle);
					
					inst_.x = random_range(bbox_left, bbox_right);
					inst_.y = random_range(bbox_top, bbox_bottom);
					
				}	
			
				createDrops = false;
			}
			
		}
		
		deathTime--;
		
		if deathTime < 0 or keyUp {
			transitionStart(global.checkPointData.myRoom, Trans_in, Trans_out);
		}
	
	break;
	
}