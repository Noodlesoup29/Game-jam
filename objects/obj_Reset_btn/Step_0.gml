/// @description Insert description here
// You can write your code in this editor

myFunc_ = function() {
	image_index = 1;
	audio_play_sound(snd_Toggle_3,1,false);	
	resetTimer();
	
	global.checkPointData = {

		myRoom : rm_1Bedroom,
		myX : 0,
		myY : 0,
	
	}
	
	reseted = true;
}

mouseClicked(myFunc_);