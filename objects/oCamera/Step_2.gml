/// @description Insert description here
// You can write your code in this editor
#macro view view_camera[0]

var inSelectionRoom = inSelectionRm();

if inSelectionRoom {
	
	camera_set_view_size(view,view_width,view_height);

	var cur_x = camera_get_view_x(view);
	var cur_y = camera_get_view_y(view);
	
	var _x = xCoor;
	var _y = yCoor;
	
	global.cameraX = cur_x + (view_width / 2);
	global.cameraY = cur_y + (view_height / 2);

	#region SEQUENCE FIX
		if layer_sequence_exists("transition",global.transitionInSeq) {
			layer_sequence_x(global.transitionInSeq,xCoor + (view_width / 2));	
			layer_sequence_y(global.transitionInSeq,yCoor + (view_height / 2));	
		}

		if layer_sequence_exists("transition",global.transitionOutSeq) {
			layer_sequence_x(global.transitionOutSeq,xCoor + (view_width / 2));	
			layer_sequence_y(global.transitionOutSeq,yCoor + (view_height / 2));	
		}
	#endregion
	camera_set_view_pos(view,_x,_y);
		
} else {

	camera_set_view_size(view,view_width,view_height);
	
	if instance_exists(obj_Ice_cube) {
		cameraBoundingBox.left = camera_get_view_x(view);
		cameraBoundingBox.right = camera_get_view_x(view) + view_width;
		cameraBoundingBox.top = camera_get_view_y(view);
		cameraBoundingBox.bottom = camera_get_view_y(view) + view_height;

		var playerCamYOffset = 30;	

		switch cameraTypeLock {

			case typeOfCameraLock.playerLock:
		
				xCoor = obj_Ice_cube.x;
				yCoor = obj_Ice_cube.y - (playerCamYOffset);
		
				camSpeed = 0.25;
			break;
	
			case typeOfCameraLock.standardLock:
	
				xCoor = obj_Ice_cube.x + ((keyRight - keyLeft) * 40);
				yCoor = obj_Ice_cube.y - (playerCamYOffset);
		
				camSpeed = 0.1;
			break;
	
			case typeOfCameraLock.playerLockY:
	
				xCoor = obj_Ice_cube.x;
				yCoor = cameraSettings.myY;
	
				camSpeed = 0.25;
			break;
	
			case typeOfCameraLock.playerLockX:
	
				xCoor = cameraSettings.myX;
				yCoor = obj_Ice_cube.y - (playerCamYOffset);
		
				camSpeed = 0.1;
			break;
	
			case typeOfCameraLock.locationLock:
	
		
				xCoor = cameraSettings.myX;
				yCoor = cameraSettings.myY;
		
				camSpeed = 0.1;
			break;

		}

		if cameraTypeLock != typeOfCameraLock.locationLock {
			var _x = clamp(xCoor - (view_width / 2), global.cameraLeftBB, global.cameraRightBB - view_width);
			var _y = clamp(yCoor - (view_height / 2), global.cameraTopBB, global.cameraBottomBB - view_height);
		} else {
			var _x = xCoor - (view_width / 2);
			var _y = yCoor - (view_height / 2);
		}
	
		var cur_x = camera_get_view_x(view);
		var cur_y = camera_get_view_y(view);

		global.cameraX = cur_x + (view_width / 2);
		global.cameraY = cur_y + (view_height / 2);

		var _spd = camSpeed;
	
		if global.midTransition == false {
			camera_set_view_pos(view,
			lerp(cur_x,_x,_spd),
			lerp(cur_y,_y,0.2)
			);
		} else {
			#region SEQUENCE FIX
			if layer_sequence_exists("transition",global.transitionInSeq) {
				layer_sequence_x(global.transitionInSeq,_x + (oCamera.view_width / 2));	
				layer_sequence_y(global.transitionInSeq,yCoor);	
			}

			if layer_sequence_exists("transition",global.transitionOutSeq) {
				layer_sequence_x(global.transitionOutSeq,_x + (oCamera.view_width / 2));	
				layer_sequence_y(global.transitionOutSeq,yCoor);	
			}
			#endregion
			camera_set_view_pos(view,_x,_y);
		}
	}
	
}