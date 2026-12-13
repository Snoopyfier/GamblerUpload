function playMana()
{
	
	if roll = 0 and keyboard_check_pressed(vk_space)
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