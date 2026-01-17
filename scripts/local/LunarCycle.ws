function EMSToString(phase : EMoonState) : string
{
    if (phase == EMS_NotFull)
        return "NotFull";
    else if (phase == EMS_Full)
        return "Full";
    else if (phase == EMS_Red)
        return "Red";
    else if (phase == EMS_Any)
        return "Any";
    else
        return "Unknown";
}

exec function MoonCycle()
{
    var gt : GameTime;
    var day, hour, nightNum, lunation, redPeriod, moonStage, moonPeriods : int;
    var phase : EMoonState;

    lunation  = theGame.envMgr.lunation;
    redPeriod = theGame.envMgr.redMoonPeriod;
    phase = GetCurMoonState();

    gt   = theGame.GetGameTime();
    day  = GameTimeDays(gt);
    hour = GameTimeHours(gt);

    nightNum = day;
    if (hour > 12)
        nightNum += 1;

    moonStage   = nightNum % lunation;
    moonPeriods = (nightNum / lunation) % redPeriod;

    GetWitcherPlayer().DisplayHudMessage("Moon position: " + (moonStage + 1) + " / " + lunation + " (full moon at 9)");
    GetWitcherPlayer().DisplayHudMessage("Red moon position: " + (moonPeriods +1) + " / " + redPeriod + " (blood moon every 3rd cycle)");

    if (moonStage == 8) {
        if (moonPeriods == 2) {
            GetWitcherPlayer().DisplayHudMessage("Prediction: Tonight is a BLOOD MOON.");
            if (phase != EMS_Red)
                GetWitcherPlayer().DisplayHudMessage("EMS reports " + EMSToString(phase));
        } else {
            GetWitcherPlayer().DisplayHudMessage("Prediction: Tonight is a FULL MOON.");
            if (phase != EMS_Full)
                GetWitcherPlayer().DisplayHudMessage("EMS reports " + EMSToString(phase));
        }
    } else {
        GetWitcherPlayer().DisplayHudMessage("Prediction: Tonight is not a full moon.");
        if (phase != EMS_NotFull)
            GetWitcherPlayer().DisplayHudMessage("EMS reports " + EMSToString(phase));
    }
}