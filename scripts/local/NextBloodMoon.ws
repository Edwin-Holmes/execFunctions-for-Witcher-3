exec function NextBloodMoon()
{
    var gt : GameTime;
    var day, hour, nightNum : int;
    var lunation, redPeriod, moonPeriods : int;
    var found, i, n, maxSearch : int;
    var phase : EMoonState;

    lunation  = theGame.envMgr.lunation;
    redPeriod = theGame.envMgr.redMoonPeriod;
    phase = theGame.envMgr.GetCurMoonState();

    gt   = theGame.GetGameTime();
    day  = GameTimeDays(gt);
    hour = GameTimeHours(gt);

    nightNum = day;
    if (hour > 12)
        nightNum += 1;

    if (theGame.envMgr.IsRedMoon())
    {
        GetWitcherPlayer().DisplayHudMessage("Blood moon tonight.");
        return;
    }

    maxSearch = lunation * redPeriod * 2;
    found = -1;
    
    for (i = 1; i <= maxSearch; i = i + 1)
    {
        n = nightNum + i;

        if ((n % lunation) == 8) {
            moonPeriods = n / lunation;
            moonPeriods = moonPeriods % redPeriod;

            if (moonPeriods == 2) {
                found = i;
                break;
            }
        }
    }


    if (found == -1)
        GetWitcherPlayer().DisplayHudMessage("No blood moon found in cycle.");
    else
        GetWitcherPlayer().DisplayHudMessage("Nights until next blood moon: " + found);

    if (found == 0 && phase != EMS_Red)
        GetWitcherPlayer().DisplayHudMessage("Predicted Tonight but EMS is not Red.");
    else if (found > 0 && phase == EMS_Red)
         GetWitcherPlayer().DisplayHudMessage("EMS is Red but predicted later.");
}