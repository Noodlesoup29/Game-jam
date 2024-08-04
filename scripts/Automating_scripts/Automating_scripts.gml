// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information

#region GENERAL STUFF

function textCenter() {

	draw_set_halign(fa_center);
	draw_set_valign(fa_center);
	
}

function mouseClicked(func_) {
	if place_meeting(x,y,oCursor) {
		if mouse_check_button_pressed(mb_any) {
			func_();
		}
	}
}

function quadraticEquation(a_, b_, c_) {

	//a_ is gravity
	//b_ is vSpeed
	//c_ is distance

	return ( ((-(b_)) + sqrt( abs((b_ * b_) - (4 * a_ * c_)))) / (2 * a_) )
	
}

function changeScaleSmooth(xScaleDest_, yScaleDest_, scaleSpeed_) {
	image_xscale = lerp(image_xscale, xScaleDest_, scaleSpeed_);	
	image_yscale = lerp(image_yscale, yScaleDest_, scaleSpeed_);	
}

function doButtonFunction(myFunc_, myHovFunc_, myClickFunc_) {
	
	/* Explanation
	
		This method can be found on buttons.
		
		There are three things this function requires in its parameters (all are functions):
		
			1. Click function
			2. Hover function
			3. Extra click function
			
		When you click the button, the click function executes. When you
		hover over the button, the hover button executes. As for the extra click
		function, I have no clue what it does. I've yet to find it being used.
		
	*/
	
	if locked == false {
		
		if global.midTransition == false {
			if place_meeting(x,y,oCursor) {
				myHovFunc_();
			
				if oneTime {
					audio_play_sound(snd_Hover,1,false);
					oneTime = false;
				}
			
				if mouse_check_button_pressed(mb_left) {
					myFunc_();	
					myClickFunc_();
				}
			} else {
				oneTime = true;
				changeScaleSmooth(1,1,0.3);
				image_index = 0;
			}
		}
		
	} else {
		
		changeScaleSmooth(1,1,0.3);
		image_index = 2;
			
	}
	
}

function killPlayer() {
	
	if currentState != enemy_states.death {
		with obj_Ice_cube {
			if playerState != player_states.death {
				sprite_index = mySprites.death;
				playerState = player_states.death;
				image_index = 0;
			}
		}
	}
	
}

function createDashEffect(obj_,timer_) {
	
	var inst_ = instance_create_depth(x,y,depth - 1, obj_);
	inst_.timer = timer_;
	inst_.follow = other.id
	
	return inst_;
	
}

function createEffectStill(obj_,sprite_, alphaRate_, timer) {
	var inst = instance_create_depth(x,y,depth - 1, obj_, {
		sprite_index : sprite_,
		myTimer : timer,
		alphaRate : alphaRate_
	});
	return inst;
}

function createEffectExt(obj_, speed_, dir_, speedMult_, alphaRate_, spr_) {
	
	var inst_ = instance_create_depth(x,y,depth - 1, obj_, {
		mySpeed : speed_,
		direction : dir_,
		speedMult : speedMult_,
		alphaRate : alphaRate_,
		sprite_index : spr_
	});
	
	return inst_;
	
}

function inSelectionRm() {
	
	var check_ = (room == Menu) or (room == rm_Controls);
	
	return check_;
	
}

#endregion

#region GAMEPLAY ROOMS SCRIPTS

function setCameraBoudingBox(left_, right_, top_, bottom_) {
	
	/* Explanation
	
		This sets the bounding box for the camera of a given room.
		
		If you set the left bouding box to 0, the camera will not leave
		the left side of the room but will be locked there.
		
		This function is utilized in the creation event of rooms
	
	*/
	
	global.cameraLeftBB = left_;
	global.cameraRightBB = right_;
	global.cameraTopBB = top_;
	global.cameraBottomBB = bottom_;
	
}

function setEnemyBoundingAreas(left_, right_) {

	leftBound = left_;
	rightBound = right_;
	
}

function setEnemyBoundingAreasExt(left_, right_, bot_) {

	leftBound = left_;
	rightBound = right_;
	bottomBound = bot_;
	
}

function throwIce(midPoin_, mouseDistX_, mouseDistY_, mouseDir_) {
	
	if throwingCooldown > 0 {
		throwingCooldown--;	
	} else {
			
		if mouse_check_button_pressed(mb_left) {
			var myIce = instance_create_depth(x,midPoin_,depth-1, obj_Ice_cube_throwable);
				
			myIce.hSpeed = (playerState = player_states.sliding) ? (dcos(mouseDir_) * clamp(mouseDistX_, 3, 12) + hSpeed) 
																   : (dcos(mouseDir_) * clamp(mouseDistX_, 3, 12) + hSpeed / 1.5);
			myIce.vSpeed = dsin(mouseDir_ + 180) * clamp(mouseDistY_, 3, 12) + vSpeed / 2;
			
			image_index = 0
			throwingIce = true;
			heatMeter += 20;
			throwingCooldown = throwingCooldownMax;
				
		}

	}
	
}

function resetTimer() {
	global.playTimer = 0;	
}

function setCheckpoint(room_, x_, y_) {
	
	global.checkPointData.myRoom = room_;
	global.checkPointData.myX = x_;
	global.checkPointData.myY = y_;
	
}

function enemyDie() {
	if createOnce {
		var myEft = instance_create_layer(x,y, "Instances", obj_Enemy_death_effect);
		myEft.follow = id;
		hSpeed = 0;
		createOnce = false;
	}	
}

#endregion

#region ETC SCRIPTS

function createManagers() {
	
	/* Explanation
	
		This method is used in everyroom (At least thats what is supposed to happen)
		
		It creates the camera and manager to set ALL the data and values that are needed
		for the game to work. This is more of a dev thing. If I decide to open up the shop
		room first instead of the menu, the game might crash because there is no manager which
		means the global values wont be set which means the shop is reading off nothing which means the
		game will crash.
		
		This method prevents bug that could occur on first time start up on a different room.
	
	*/
	
	if !instance_exists(oCamera) {
		instance_create_layer(0,0,"Managers", oCamera);
	}

	if !instance_exists(oManager) {
		instance_create_layer(0,0,"Managers", oManager);
	}	
	
	oCamera.xCoor = obj_Ice_cube.x;
	oCamera.yCoor = obj_Ice_cube.y;
	
}

function Save_scripts(string_, fileName_){

	var file = file_text_open_write(fileName_);
	file_text_write_string(file, string_);
	file_text_close(file);

}

#endregion
