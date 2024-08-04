sprite_index = spr_Controls_btn;

myTapFunc = function() {
	audio_play_sound(snd_Toggle_3,1,false);
	transitionStart(rm_Controls, Trans_in,Trans_out);
}

myHoverFunc = function() {
	changeScaleSmooth(1.1,1.1,0.3);
	image_index = 1;
}

myClickFunc = function() {
	
}