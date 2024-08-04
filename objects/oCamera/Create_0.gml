/// @description Insert description here
// You can write your code in this editor

enum typeOfCameraLock {
	playerLock,
	standardLock,
	playerLockX,
	playerLockY,
	locationLock
}

cameraTypeLock = typeOfCameraLock.playerLock;

cameraBoundingBox = {

	left : 0,
	right : 0,
	top : 0,
	bottom : 0

}

cameraSettings = {

	myX : 0,
	myY : 0

}

view_width = 512;
view_height = 288;

window_scale = 2;

xCoor = 0;
yCoor = 0;
camera_set_view_pos(view,xCoor,yCoor);
global.cameraX = 0;
global.cameraY = 0;
global.cameraLeftBB = 0;
global.cameraRightBB = 0;
global.cameraTopBB = 0;
global.cameraBottomBB = 0;

window_set_size(view_width * window_scale, view_height * window_scale);
window_center();

surface_resize(application_surface,view_width * window_scale, view_height * window_scale);

shakeNumber = 0;