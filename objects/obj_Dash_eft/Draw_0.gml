/// @description Insert description here
// You can write your code in this editor

if setValues == false {
	gpu_set_fog(true,#51e7f5,0,0)
	draw_sprite_ext(mySprite, myIndex, x, y, 1, 1, 0,  c_white, image_alpha / 1.5);
	gpu_set_fog(false,#51e7f5,0,0)
}