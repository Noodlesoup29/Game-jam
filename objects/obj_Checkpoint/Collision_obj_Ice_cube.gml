/// @description Insert description here
// You can write your code in this editor

if global.checkPointData.myX != x and global.checkPointData.myY != y and activated == false{
	audio_play_sound(snd_Checkpoint, 1, false);
	setCheckpoint(room,x,y);
	activated = true;
}

