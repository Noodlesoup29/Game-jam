/// @description Insert description here
// You can write your code in this editor

instance_create_depth(x,y,depth-1,oDebugger);

#macro TILESIZE 16

global.midTransition = false;
global.roomTarget = -1;
global.playTimer = 0;
global.tutorial = false;

//Sequence fix variables
global.transitionInSeq = noone;
global.transitionOutSeq = noone;

pause = false;

enum player_states {

	walking,
	sliding,
	hurt,
	death

}
enum enemy_states {
	
	idle,
	attack,
	death
	
}

global.checkPointData = {

	myRoom : rm_1Bedroom,
	myX : 0,
	myY : 0,
	
}