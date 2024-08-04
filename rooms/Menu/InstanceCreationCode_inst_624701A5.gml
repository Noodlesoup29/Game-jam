sprite_index = spr_Play_btn;

myTapFunc = function() {
	audio_play_sound(snd_Toggle_3,1,false);
	transitionStart(global.checkPointData.myRoom, Trans_in,Trans_out);
}

myHoverFunc = function() {
	changeScaleSmooth(1.1,1.1,0.3);
	image_index = 1;
}

myClickFunc = function() {
	
}