/// @description Insert description here
// You can write your code in this editor

if global.checkPointData.myX != 0 and global.checkPointData.myY != 0 {
	x = global.checkPointData.myX;
	y = global.checkPointData.myY;
}

hSpeed = 0;
vSpeed = 0;
momentum = 0;
maxSpeed = 3;
accelerationAmt = 0.05;
gravAmt = 0.3;
maxGrav = gravAmt;
jumpAmt = -4.75;
stepTimer = 0;

throwingCooldownMax = 40;
throwingCooldown = 0;
throwingIce = false;

slideTimerMax = 60
slideTimer = 0;
slideTimerCooldownMax = 180;
slideTimerCooldown = 0;
slideBonusTimer = 10;
landed = false;
slideSpeed = 6;
slideBoost = false;
slideEftTimer = 0;
slideDashEftTimer = 0;

aerial = false;
coyoteTime = 0;
coyoteTimeMax = 5;

bufferJumpTime = 0;
bufferJumpCheck = false;
bufferJumpTimeShift = 0;
bufferJumpCheckShift = false;

createDrops = true;
deathTime = 100;
deathSnd = true;

heatMeterMax = 600;
heatMeter = 0;
saltMeter = 0;

//debugCounter = 0;

playerState = player_states.walking;

mySprites = {

	idle : spr_Ice_cube_idle,
	walk : spr_Ice_cube_walk,
	jump : spr_Ice_cube_jump,
	fall : spr_Ice_cube_fall,
	slide : spr_Ice_cube_slide,
	slide_ini : spr_Ice_cube_slide_initiate,
	slide_end : spr_Ice_cube_slide_end,
	death : spr_Ice_cube_death
	
}