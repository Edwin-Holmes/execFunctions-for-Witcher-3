exec function NextFullMoon()
{
    var gt : GameTime;
    var day, hour, nightNum, lunation, i, n, found : int;
    var phase : EMoonState;

    gt       = theGame.GetGameTime();
    day      = GameTimeDays(gt);
    hour     = GameTimeHours(gt);
    lunation = theGame.envMgr.lunation;
    phase    = GetCurMoonState();

    nightNum = day;
    if (hour > 12)
        nightNum += 1;

    found = -1;
    for (i = 0; i <= lunation; i = i + 1)
    {
        n = nightNum + i;
        if ((n % lunation) == 8) {
            found = i;
            break;
        }
    }

    if (found == -1)
        GetWitcherPlayer().DisplayHudMessage("No full moon found in cycle.");
    else
        GetWitcherPlayer().DisplayHudMessage("Nights until next full moon: " + found);

    if (found != 0 && (phase == EMS_Full || phase == EMS_Red))
        GetWitcherPlayer().DisplayHudMessage("EMS says full; prediction says not yet.");
    else if (found == 0 && phase == EMS_NotFull)
        GetWitcherPlayer().DisplayHudMessage("Prediction says full moon; EMS says not full.");
}