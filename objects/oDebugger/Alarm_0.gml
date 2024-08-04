/// @description Insert description here
// You can write your code in this editor

var containsItems = false;

for(var i = 0; i < array_length(debugArray); i++) {
		
	if debugArray[i] != undefined {
		containsItems = true;
	}
		
}

if (containsItems) {

	debugString = "";

	for(var i = 0; i < array_length(debugArray); i++) {
		
		debugString += $"Debug value {i + 1}: {debugArray[i]}";
		debugString += "\n"
		
	}

	Save_scripts(debugString, "I:\\Game dev stuff\\Trash bins\\Debug_Files.txt");
	
	//show_message("Helo")
	
}
alarm[0] = 10;