exec function whereami()
{
	var levelFolder, levelName, debugStr 	: string;
	var pos									: Vector;

	levelFolder = StrAfterFirst( theGame.GetWorld().GetPath(), StrChar(92) );
	levelFolder = StrBeforeFirst( levelFolder, StrChar(92) );

	levelName = StrAfterLast( theGame.GetWorld().GetPath(), StrChar(92) );
	levelName = StrReplace( levelName, ".w2w", "" );
	
	pos = thePlayer.GetWorldPosition();
	
	debugStr = "Level folder: " + levelFolder + " | Level name: " + levelName;
	debugStr += "<br>X: " + pos.X + " | Y: " + pos.Y + " | Z: " + pos.Z;
	GetWitcherPlayer().DisplayHudMessage( debugStr );
}