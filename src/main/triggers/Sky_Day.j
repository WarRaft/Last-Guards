trigger gg_trg_Sky_Day = null

function Trig_Sky_Day_Actions
    SetSkyModel("Environment\\Sky\\LordaeronSummerSky\\LordaeronSummerSky.mdl")
endfunction

function InitTrig_Sky_Day
    gg_trg_Sky_Day = CreateTrigger()
    TriggerRegisterGameStateEventTimeOfDay(gg_trg_Sky_Day, EQUAL, 12.)
    TriggerAddAction(gg_trg_Sky_Day, function Trig_Sky_Day_Actions)
endfunction
