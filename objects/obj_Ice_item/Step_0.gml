/// @description Insert description here
// You can write your code in this editor

// Inherit the parent event
event_inherited();

myFunction = function() {
	
	var loseAmt_ = 300
	
	if obj_Ice_cube.heatMeter - loseAmt_ > 0 {
		obj_Ice_cube.heatMeter -= loseAmt_;
	} else {
		obj_Ice_cube.heatMeter = 0;		
	}
	
}