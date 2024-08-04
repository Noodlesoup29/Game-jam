sprite_index = spr_Exit_btn;

myTapFunc = function() {
	audio_play_sound(snd_Toggle_2,1,false);
	transitionStart(Menu, Trans_in,Trans_out);
}

myHoverFunc = function() {
	changeScaleSmooth(1.1,1.1,0.3);
	image_index = 1;
}

myClickFunc = function() {
	
}