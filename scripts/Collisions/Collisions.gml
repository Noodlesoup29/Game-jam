// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information

function Collisions(tileMapName_){
	
	/*
	var keyLeft = keyboard_check(ord("A"));
	var keyRight = keyboard_check(ord("D"));
	var keyUp = keyboard_check(ord("W"));
	var keyDown = keyboard_check(ord("S"));
	var keySpace = keyboard_check_pressed(vk_space);
	var keySpaceHold = keyboard_check(vk_space);
	*/

	var bbox_Side;
	var tileMap = layer_tilemap_get_id(tileMapName_);
	
	if (hSpeed > 0) {
		bbox_Side = bbox_right;
	} else {
		bbox_Side = bbox_left;
	}
	
	var myCenter = y - (bbox_bottom - bbox_top) / 2
	
	if (tilemap_get_at_pixel(tileMap, bbox_Side + hSpeed, bbox_top) != 0 || 
	tilemap_get_at_pixel(tileMap, bbox_Side + hSpeed, bbox_bottom) != 0 || 
	tilemap_get_at_pixel(tileMap, bbox_Side + hSpeed, myCenter + (abs(bbox_bottom - myCenter))) != 0 ||
	tilemap_get_at_pixel(tileMap, bbox_Side + hSpeed, myCenter - (abs(myCenter - bbox_top) )) != 0 ||
	tilemap_get_at_pixel(tileMap, bbox_Side + hSpeed, myCenter) != 0
	) {

		if hSpeed > 0 {
			x = x - (x mod TILESIZE) + (TILESIZE - 1) - (bbox_right - x);	
		} else {
			x = x - (x mod TILESIZE) - (bbox_left - x);	
		}
		
		hSpeed = 0;
		momentum = 0;
	
	}
	
	if vSpeed > 0 {
		bbox_Side = bbox_bottom;
	} else {
		bbox_Side = bbox_top;
	}
	
	if (tilemap_get_at_pixel(tileMap, bbox_left, bbox_Side + vSpeed) != 0 || 
	tilemap_get_at_pixel(tileMap, bbox_right, bbox_Side + vSpeed) != 0 ||
	tilemap_get_at_pixel(tileMap, bbox_left + (x - bbox_left) / 2, bbox_Side + vSpeed) != 0 || 
	tilemap_get_at_pixel(tileMap, bbox_right - (bbox_right - x) / 2, bbox_Side + vSpeed) != 0
	) {
		
		if vSpeed > 0 {
			y = y - (y mod TILESIZE) + (TILESIZE - 1) - (bbox_bottom - y);	
			aerial = false;
		} 

		vSpeed = 0;
	
	}
	
	if (tilemap_get_at_pixel(tileMap, bbox_left + 1, bbox_bottom + sign(gravAmt)) == 0) and (tilemap_get_at_pixel(tileMap, bbox_right, bbox_bottom + sign(gravAmt)) == 0) and (tilemap_get_at_pixel(tileMap, x, bbox_bottom + sign(gravAmt)) == 0) {
		aerial = true;
	}
	
}

function CollisionsIceCube(tileMapName_){
	
	if (!is_nan(bbox_top) && !is_nan(bbox_bottom) && !is_nan(bbox_left) && !is_nan(bbox_right)) {
	
		var bbox_Side;
		var tileMap = layer_tilemap_get_id(tileMapName_);
	
		if (hSpeed > 0) {
			bbox_Side = bbox_right;
		} else {
			bbox_Side = bbox_left;
		}
	
		var myCenter = y - (bbox_bottom - bbox_top) / 2
	
		if (tilemap_get_at_pixel(tileMap, bbox_Side + hSpeed, bbox_top) != 0 || 
		tilemap_get_at_pixel(tileMap, bbox_Side + hSpeed, bbox_bottom) != 0 || 
		tilemap_get_at_pixel(tileMap, bbox_Side + hSpeed, myCenter + (abs(bbox_bottom - myCenter))) != 0 ||
		tilemap_get_at_pixel(tileMap, bbox_Side + hSpeed, myCenter - (abs(myCenter - bbox_top) )) != 0 ||
		tilemap_get_at_pixel(tileMap, bbox_Side + hSpeed, myCenter) != 0
		) {

			if hSpeed > 0 {
				x = x - (x mod TILESIZE) + (TILESIZE - 1) - (bbox_right - x);	
			} else {
				x = x - (x mod TILESIZE) - (bbox_left - x);	
			}
		
			hSpeed = 0;
	
		}
	
		if vSpeed > 0 {
			bbox_Side = bbox_bottom;
		} else {
			bbox_Side = bbox_top;
		}
	
		if (tilemap_get_at_pixel(tileMap, bbox_left, bbox_Side + vSpeed) != 0 || 
		tilemap_get_at_pixel(tileMap, bbox_right, bbox_Side + vSpeed) != 0 ||
		tilemap_get_at_pixel(tileMap, bbox_left + (x - bbox_left) / 2, bbox_Side + vSpeed) != 0 || 
		tilemap_get_at_pixel(tileMap, bbox_right - (bbox_right - x) / 2, bbox_Side + vSpeed) != 0
		) {
		
			if vSpeed > 0 {
				y = y - (y mod TILESIZE) + (TILESIZE - 1) - (bbox_bottom - y);	
			
			} 
			aerial = false;
			vSpeed = 0;
	
		}
	
		if (tilemap_get_at_pixel(tileMap, bbox_left + 1, bbox_bottom + 2) == 0) and 
		(tilemap_get_at_pixel(tileMap, bbox_right, bbox_bottom + 2) == 0) and
		(tilemap_get_at_pixel(tileMap, x, bbox_bottom + 2) == 0) {
			aerial = true;
		}

	}
	
}