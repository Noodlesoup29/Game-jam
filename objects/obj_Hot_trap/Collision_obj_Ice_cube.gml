with obj_Ice_cube {
	if playerState != player_states.death {
		sprite_index = mySprites.death;
		playerState = player_states.death;
		image_index = 0;
	}
}