// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function TransitionSequence (_type) {
	
	global.midTransition = true;
	if (layer_exists("transition")) layer_destroy("transition");
	var _lay = layer_create(-999999, "transition");

	layer_sequence_create(_lay,global.cameraX,global.cameraY,_type);

}

function transitionStart(_room, _typeOut, _typeIn){
	
	if !(global.midTransition) {
		
		global.transitionInSeq = _typeOut;
		global.transitionOutSeq = _typeIn;
		
		global.roomTarget = _room;
		TransitionSequence(_typeOut);
		layer_set_target_room(_room);
		TransitionSequence(_typeIn);
		layer_reset_target_room();
		
		return true;
		
	}
	else return false;

}

function changeRoom(){
	
	with oCamera {
		xCoor = 0;
		yCoor = 0;
	}
	
	room_goto(global.roomTarget);
}

function TransitionFinished() {
	global.transitionInSeq = noone;
	global.transitionOutSeq = noone;
	global.roomTarget = noone;
	layer_sequence_destroy(self.elementID);
	global.midTransition = false;
}

function setFadeInSeq() {
	global.transitionInSeq = self.elementID;
}

function setFadeOutSeq() {
	global.transitionInSeq = self.elementID;
}