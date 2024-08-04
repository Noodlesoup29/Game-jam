/// @description Insert description here
// You can write your code in this editor

draw_set_font(Awfully_digital);
draw_set_color(c_black);
draw_set_halign(fa_left);

var inSelectionRoom = inSelectionRm();

if !inSelectionRoom {

if global.midTransition == false and global.tutorial == true{
	
	#region TIMER
	var hours = 0;
	var minutes = 0;
	var seconds = 0;
	var milliseconds = 0;
	
	hours = floor(global.playTimer / (1000 * 60 * 60));
	minutes = floor((global.playTimer % (1000 * 60 * 60)) / (1000 * 60));
	seconds = floor((global.playTimer % (1000 * 60)) / 1000);
	milliseconds = floor(global.playTimer mod 1000);

	draw_text_transformed(20,20,"Timer: " + string(minutes) + ":" + string(seconds) + "." + string(milliseconds),3,3, 0);
	#endregion
	
	#region HEAT METER
	var scale_ = oCamera.window_scale;

	var x_ = (512 - 50) * scale_;
	var y_ = (100) * scale_;
	var inst_ = obj_Ice_cube;

	var thermWidth_ = 10;
	var thermMaxHeight = 76 * scale_;

	var multiplier_ = (inst_.heatMeter/inst_.heatMeterMax);
	
	currentNum = lerp(currentNum,thermMaxHeight * multiplier_, 0.2)

	draw_sprite_ext(spr_Thermometer_outline, 0, x_, y_, scale_, scale_, 0, c_white, 1);

	draw_sprite_ext(spr_Thermometer_layer, 0, x_, y_, scale_, scale_, 0, c_white, 1);
	draw_sprite_ext(spr_Thermometer_bar_1, 0, x_, y_, thermWidth_, currentNum, 0,c_white, 1);
	draw_sprite_ext(spr_Thermometer_layer_2, 0, x_, y_, scale_, scale_, 0, c_white, 1);
	#endregion
	
	#region SHOOT METER
	var scale_ = oCamera.window_scale;

	var x_ = (50) * scale_;
	var y_ = (70) * scale_;
	var inst_ = obj_Ice_cube;

	var multiplier_ = (inst_.throwingCooldown/inst_.throwingCooldownMax);
	
	
	currentNumShootCool = sprite_get_number(spr_Ice_shoot_inner) * multiplier_;

	draw_sprite_ext(spr_Ice_shoot_outer, 0, x_, y_, scale_, scale_, 0, c_white, 1);

	draw_sprite_ext(spr_Ice_shoot_inner, currentNumShootCool, x_, y_, scale_, scale_, 0, c_white, 1);
	#endregion
	
	#region SLIDE METER
	var scale_ = oCamera.window_scale;

	var x_ = (50) * scale_;
	var y_ = (120) * scale_;
	var inst_ = obj_Ice_cube;

	var multiplier_ = (inst_.slideTimerCooldown/inst_.slideTimerCooldownMax);
	
	
	currentNumSlideCool = sprite_get_number(spr_Slide_inner) * multiplier_;

	draw_sprite_ext(spr_Slide_outline, 0, x_, y_, scale_, scale_, 0, c_white, 1);

	draw_sprite_ext(spr_Slide_inner, currentNumSlideCool, x_, y_, scale_, scale_, 0, c_white, 1);
	#endregion
	
}

}