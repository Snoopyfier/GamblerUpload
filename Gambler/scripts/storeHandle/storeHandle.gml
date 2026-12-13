function storeHandle()
{
    var shopX = 0;
    var shopY = 0;
    var shopSize = 430 * 0.3;

    if mouse_check_button_pressed(mb_left)
    {
        if (point_in_rectangle(mouse_x, mouse_y, shopX, shopY,  shopX + shopSize, room_height))
        {
            shop = !shop;
        }
    }
}

function storeDraw()
{
    var shopSize = 430 * 0.3;
	var scalX = 0.3
	var scalY = 1.5
	var alph = 1
	
	if mouse_x <  shopSize and mouse_y < room_height and mouse_y > 0{alph = 0.7}
	
    draw_sprite_ext(sShopBG, 0, 0, 60 , 0.3, 1.5, 0, c_white, alph);
}