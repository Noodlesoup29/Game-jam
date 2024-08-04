/// @description Insert description here
// You can write your code in this editor

if global.tutorial {
	instance_destroy();	
	exit;
}

if place_meeting(x,y, obj_Ice_cube) {
	tutorial = true;	
}

if tutorial {

	switch (cutsceneState) {
	
		case 0:
		
			oCamera.cameraTypeLock = typeOfCameraLock.locationLock;
			
			oCamera.cameraSettings = {
				myX : 566,
				myY : 547
			}
			
			if round(oCamera.xCoor) == 566 and round(oCamera.yCoor) == 547 {
				
				if !instance_exists(obj_Textbox) {
					myTextbox = instance_create_layer(obj_Ice_cube.x, obj_Ice_cube.y, "Managers", obj_Textbox);	
					myTextbox.follow = id;
					
					myTextbox.charCount++;
					
					cutsceneState++;
				}
				
			}
		
		break;
		
		case 1:
		
			myTextbox.myText = "Oh no! (Walk out of frame to skip)";
		
		break;
		
		case 2:
		
			myTextbox.myText = "If I dont get back to the fridge, I'll melt!";
		
		break;
		
		case 3:
		
			myTextbox.myText = "I have to find a way to get back.";
		
		break;
		
		case 4:
		
			myTextbox.myText = "I can move around WASD and space bar.";
			
			if createVideos[0] == false {
				video_close();
				
				var status_ = video_get_status();
				
				if status_ != video_status_playing {
					video = video_open("Movement video.mp4");
			
					video_enable_loop(true);
					createVideos[0] = true;
				} else {
					video_close();
				}
				
			}
			
		break;
		
		case 5:
			
			cutsceneState++;
			
		break;
		
		case 6:
		
			myTextbox.myText = "Along with that, I can press LMB to throw ice in the direction of my mouse. My movement affects its speed!";
			
			if createVideos[1] == false {
				
				var status_ = video_get_status();
				
				if status_ != video_status_playing {
					video = video_open("Throw ice video .mp4");
			
					video_enable_loop(true);
					createVideos[1] = true;
				} else {
					video_close();
				}
				
			}
		
		break;
		
		case 7:
			
			cutsceneState++;
			
		break;
		
		case 8:
		
			myTextbox.myText = "I can slide using RMB. I can jump out of a slide and also perform a superjump! Which is jumping out a slide without moving.";
			
			if createVideos[2] == false {
				
				var status_ = video_get_status();
				
				if status_ != video_status_playing {
					video = video_open("Slide video.mp4");
			
					video_enable_loop(true);
					createVideos[2] = true;
				} else {
					video_close();
				}
				
			}
		
		break;
		
		case 9:
			
			cutsceneState++;
			
		break;
		
		case 10:
		
			myTextbox.myText = "With skill, I can perform bunny hops! I have to jump exactly when I touch the floor after a slide.";
			
			if createVideos[3] == false {
				
				var status_ = video_get_status();
				
				if status_ != video_status_playing {
					video = video_open("Bhop video.mp4");
			
					video_enable_loop(true);
					createVideos[3] = true;
				} else {
					video_close();
				}
				
			}
		
		break;
		
		case 11:
			
			cutsceneState++;
			
		break;
		
		case 12:
		
			myTextbox.myText = "Good thing its cool in this bedroom, I dont know if I can last outside though.";
		
		break;
		
		case 13:
		
			myTextbox.myText = "I must get to the kitchen!";
		
		break;
		
		case 14:
		
			global.tutorial = true;
			instance_destroy();
			instance_destroy(myTextbox);
			oCamera.cameraTypeLock = typeOfCameraLock.playerLock;
		
		break;
	
	}
	
}