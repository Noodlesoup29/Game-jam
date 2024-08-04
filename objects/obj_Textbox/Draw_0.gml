/// @description Insert description here
// You can write your code in this editor
draw_self();

var textPart = string_copy(myText, 1,charCount);

var width_ = (bbox_right - bbox_left - 5) - 10; 


draw_set_halign(fa_left)
draw_text_ext_transformed_color(x + 20,bbox_top + 5, textPart, 18, width_ * 2, 0.5,0.5, 0,c_black,c_black,c_black,c_black,image_alpha);

draw_set_halign(fa_right)

var txt_ = (charCount <= string_length(myText)) ? "Hold E to skip" : "Press E to progress";

draw_text_ext_transformed_color(bbox_right - 2,bbox_bottom - 30, txt_, 18, width_ * 2, 0.5,0.5, 0,c_black,c_black,c_black,c_black,image_alpha);