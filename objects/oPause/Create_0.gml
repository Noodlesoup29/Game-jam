/// @description Insert description here
// You can write your code in this editor

audio_play_sound(snd_Toggle_2,1,false);

oPlaybtn = instance_create_depth(x + 160,y + 10, depth - 1, obj_Button);

with oPlaybtn {

	sprite_index = spr_Play_btn;

	myTapFunc = function() {
		audio_play_sound(snd_Toggle_3,1,false);
		instance_destroy(oPause);
		instance_activate_all();
	}

	myHoverFunc = function() {
		changeScaleSmooth(1.1,1.1,0.3);
		image_index = 1;
	}

	myClickFunc = function() {
	
	}
	
}

oQuitbtn = instance_create_depth(x + 160,y + 100, depth - 1, obj_Button);

with oQuitbtn {
	
	sprite_index = spr_Quit_btn;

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
	
}