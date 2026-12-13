image_xscale = 1;
image_yscale = 0.7;
x = room_width/2 - (sprite_width*image_xscale)/2;
image_blend = #5F5F6E;

pushState = false;
pushCount = 0;
reloadTime = 40;

function handleScale(){
	if pushState //	:P
	{
		pushCount += 1;
		image_xscale = ((pushCount - reloadTime) / reloadTime) + 1;
		image_blend = #5F5F6E;
	}
	
	if pushCount >= reloadTime
	{
		pushState = false;
		pushCount = 0;
		oController.roll = 0;
		image_blend = c_white;
	}
}

