function afkCount(){
	if shop == 0 and pop = 0{afk += 1;}
	else if shop == 0{afk = 0;}
	
	if afk > 300
	{
		drawAfk = 1
	}
	else
	{
		drawAfk = 0
	}
}