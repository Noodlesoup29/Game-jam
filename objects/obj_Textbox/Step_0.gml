/// @description Insert description here
// You can write your code in this editor

x = obj_Ice_cube.x + 10;
y = obj_Ice_cube.y - 18;

image_xscale = 0.8;
image_yscale = 0.8

if charCount <= string_length(myText){
	
	if follow.alarm[0] <= 0 {
		if keyboard_check(ord("E")) {
			charCount += 1;
		} else {
			charCount += 0.5;			
		}
		
		if voice_delay > 0{
			voice_delay--;
		} else {
			
			audio_play_sound(snd_Txt,1,false, 1,0, random_range(0.9,1.1));
			voice_delay = 3;
			
		}
		
	}
		
} else {
	
	if keyboard_check_pressed(ord("E")) {
		audio_play_sound(snd_Toggle_1,1,false);
		charCount = 0;
		video_close();
		follow.alarm[0] = 10;
	}
	
}