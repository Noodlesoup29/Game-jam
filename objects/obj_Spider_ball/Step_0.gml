/// @description Insert description here
// You can write your code in this editor

image_xscale = lerp(image_xscale,maxScale, 0.2);
image_yscale = image_xscale;
image_angle += 2;

if tilemap_get_at_pixel(layer_tilemap_get_id("Collisions_ti"), x,y) != 0 {
	instance_destroy();	
}