/// @description Insert description here
// You can write your code in this editor

//draw_text(x,y,slideBonusTimer)

if throwingIce {
	
	sprite_index = spr_Ice_throw;
	
	if image_index >= image_number - 2 {
		sprite_index = spr_Ice_cube_idle;
		throwingIce = false;	
	}
	
	if hSpeed != 0 {
		draw_sprite_ext(spr_Ice_cube_walk_legs, image_index,x,y, image_xscale,image_yscale,0,c_white,image_alpha);
		draw_sprite_ext(spr_Ice_throw_head, image_index,x,y, image_xscale,image_yscale,0,c_white,image_alpha);
	} else {
		draw_sprite_ext(spr_Ice_throw, image_index,x,y, image_xscale,image_yscale,0,c_white,image_alpha);
	}
	
} else {
	
	draw_self();
	
	if playerState != player_states.death {
		visible = true;
	}
	
}