draw_sprite_ext(sHand,leftHand,224,288,0.32,0.32,0,c_white,1);
draw_sprite_ext(sHand,rightHand + 6,704,288,0.32,0.32,0,c_white,1);

countScript(mana, 20, 1200, 1, 0);

if (popVisible)
{
    countScript(leftHand + rightHand, 20, room_width/2 - (913*popScale*0.19)/2, popScale, 1);
}

if drawAfk == 1
{
	draw_text_ext_transformed(room_width / 2 - 200, 20, "Click anywhere to roll", 10, 400, 2, 2, 0);
}

storeDraw(20,30);