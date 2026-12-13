function playMana()
{
	
	if roll = 0 and mouse_check_button_pressed(mb_left) and shop == 0
	{
		leftHand = irandom_range(0,5);
		rightHand = irandom_range(0,5);
	
		mana += leftHand + rightHand;
		roll = 1;
		pop = 1;
		oReload.pushState = true;
	}
}


function playResolvePile()
{}

function playEndStep()
{}