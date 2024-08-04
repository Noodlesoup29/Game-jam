/// @description Insert description here
// You can write your code in this editor

var videoData = video_draw();
var videoStatus = videoData[0];
if videoStatus == 0 {
	draw_surface_ext(videoData[1], 440, 415, 0.2, 0.2, 0, c_white, 1);	
}