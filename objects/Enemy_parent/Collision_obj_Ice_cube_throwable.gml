/// @description Insert description here
// You can write your code in this editor

if abs(other.hSpeed) > 1{
	
	if playSnd {
		audio_play_sound(snd_Enemy_death,1,false)
		playSnd = false;
	}
	
	currentState = enemy_states.death;
}