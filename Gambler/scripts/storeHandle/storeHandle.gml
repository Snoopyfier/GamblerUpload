function storeHandle()
{
	var shopX = 0;
	var shopY = 60;
	var shopSize = 430 * 0.3;
	var shopHeight = 430 * 1.5;

	var panelSize = 430 * 1.5;
	var closeSize = 40;
	var closeX = panelSize - closeSize - 15;
	var closeY = shopY + 15;

	if mouse_check_button_pressed(mb_left)
	{
		if shop == 1
		{
			if point_in_rectangle(mouse_x, mouse_y, closeX, closeY, closeX + closeSize, closeY + closeSize)
			{
				shop = 0;
			}
		}
		else
		{
			if point_in_rectangle(mouse_x, mouse_y, shopX, shopY, shopX + shopSize, shopY + shopHeight)
			{
				shop = 1;
			}
		}
	}
}

function storeDraw()
{
	var shopSize = 430 * 0.3;
	var scalX = 0.3;
	var scalY = 1.5;
	var alph = 1;

	if shop == 1
	{
		scalX = 1.5;


		draw_sprite_ext(sShopBG, 0, 0, 60, scalX, scalY, 0, c_white, 1);

		var closeSize = 40;
		var closeX = (430 * 1.5) - closeSize - 15;
		var closeY = 75;

		draw_set_color(c_red);
		draw_rectangle(closeX, closeY, closeX + closeSize, closeY + closeSize, false);

		draw_set_color(c_white);
		draw_set_halign(fa_center);
		draw_set_valign(fa_middle);
		draw_text(closeX + closeSize / 2, closeY + closeSize / 2, "X");

		draw_set_halign(fa_left);
		draw_set_valign(fa_top);
	}
	else
	{

		if mouse_x < shopSize and mouse_y < 705 and mouse_y > 60
		{
			alph = 0.7;
		}


		draw_sprite_ext(sShopBG, 0, 0, 60, scalX, scalY, 0, c_white, alph);
	}

	draw_set_color(c_white);
}