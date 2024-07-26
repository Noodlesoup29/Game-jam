/// @description Insert description here
// You can write your code in this editor
view_width = 512;
view_height = 288;

window_scale = 2;

xCoor = 0;
yCoor = 0;
camera_set_view_pos(view,xCoor,yCoor);

window_set_size(view_width * window_scale, view_height * window_scale);
window_center();

surface_resize(application_surface,view_width * window_scale, view_height * window_scale);

shakeNumber = 0;