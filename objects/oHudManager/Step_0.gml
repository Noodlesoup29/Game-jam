/// @description Insert description here
// You can write your code in this editor

var inSelectionRoom = inSelectionRm();

if !inSelectionRoom {
	
	if global.midTransition == false and global.tutorial == true{
		global.playTimer += delta_time / 1000;
	}
	
} else {
	
	if global.midTransition == true {
		if global.checkPointData.myX == 0 and global.checkPointData.myY == 0 and global.checkPointData.myRoom == rm_1Bedroom{
			global.playTimer = 0;	
		}
	}
	
}