/// @description Insert description here
// You can write your code in this editor

cutsceneState = 0;
tutorial = false;

createVideos = [false,false,false,false];


				
/*

	Oh no!
	If I dont get back to the fridge, I'll melt!
	I have to find a way to get back.
	
	I can move around WASD and space bar.
	Along with that, I can press LMB to throw ice in the direction of my mouse
	Lastly, I can slide using RMB. With skill, I can perform bunny hops!
	
	Good thing its cool in this bedroom, I dont know if I can last outside though.
	I must get to the kitchen!

*/

if global.tutorial {
	instance_destroy();	
}