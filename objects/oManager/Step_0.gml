/// @description Insert description here
// You can write your code in this editor

var selectionRoom = inSelectionRm();

if !selectionRoom and global.midTransition == false and !instance_exists(oTutorialManager){
	if pause {
	
		if keyboard_check_pressed(vk_escape) {
			pause = false;	
		}
	
	} else {

		if keyboard_check_pressed(vk_escape) {
		
			instance_deactivate_all(true);
		
			instance_activate_object(oCamera);
			instance_activate_object(oCursor);
			instance_activate_object(oDebugger);
		
			instance_create_layer(global.cameraX,global.cameraY, "Managers", oPause);
		
			pause = true;	
		}
	
	}
}