function storeDraw(_x, _y)
{
	var shopSize = 430 * 0.3;
	var scalX = 0.3;
	var scalY = 1.5;
	var alph = 1;

	if shop == 1
	{
		scalX = 1.5;

		// Draw expanded shop
		draw_sprite_ext(sShopBG, 0, 0, 60, scalX, scalY, 0, c_white, 1);

		// Small cog
		draw_sprite_ext(sCogs, 0, 100, 180, 0.08, 0.08, 0, c_white, 1);
		draw_text(190 + _x, 160 + _y, "Small Cog");

		if smallCogOwned {draw_text(190 + _x, 200 + _y, "OWNED");}
		else {draw_text(190 + _x, 200 + _y, "100 Mana");}

		// Big cog
		draw_sprite_ext(sCogs, 0, 80, 365, 0.12, 0.12, 0, c_white, 1);
		draw_text(190 + _x, 345 + _y, "Big Cog");

		if bigCogOwned {draw_text(190 + _x, 385 + _y, "OWNED");}
		else {draw_text(190 + _x, 385 + _y, "300 Mana");}

		// Hand crank
		draw_sprite_ext(sCogs, 1, 100, 545, 0.1, 0.1, 0, c_white, 1);
		draw_text(190 + _x, 525 + _y, "Hand Crank");

		if handCrankOwned {draw_text(190 + _x, 565 + _y, "OWNED");}
		else {draw_text(190 + _x, 565 + _y, "150 Mana");}

		// Draw close button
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

		// Draw collapsed shop
		draw_sprite_ext(sShopBG, 0, 0, 60, scalX, scalY, 0, c_white, alph);
	}

	draw_set_color(c_white);
}
function storeHandle()
{
	var shopX = 0;
	var shopY = 60;
	var shopSize = 430 * 0.3;
	var shopHeight = 430 * 1.5;

	var panelSize = 430 * 1.5;
	var closeSize = 40;
	var closeX = panelSize - closeSize - 15;
	var closeY = 75;

	if mouse_check_button_pressed(mb_left)
	{
		if shop == 1
		{
			// Close shop
			if point_in_rectangle(mouse_x, mouse_y, closeX, closeY, closeX + closeSize, closeY + closeSize)
			{
				shop = 0;
			}
			else
			{
				// Purchase small cog
				if point_in_rectangle(mouse_x, mouse_y, 30, 125, 620, 250) and !smallCogOwned and mana >= 100
				{
					mana -= 100;
					smallCogOwned = true;
				}

				// Purchase big cog
				if point_in_rectangle(mouse_x, mouse_y, 30, 300, 620, 435) and !bigCogOwned and mana >= 300
				{
					mana -= 300;
					bigCogOwned = true;
				}

				// Purchase hand crank
				if point_in_rectangle(mouse_x, mouse_y, 30, 480, 620, 615) and !handCrankOwned and mana >= 150
				{
					mana -= 150;
					handCrankOwned = true;
				}
			}
		}
		else
		{
			// Open shop
			if point_in_rectangle(mouse_x, mouse_y, shopX, shopY, shopX + shopSize, shopY + shopHeight)
			{
				shop = 1;
			}
		}
	}
}