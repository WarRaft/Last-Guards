trigger gg_trg_Sky_Morning = null

function Trig_Sky_Morning_Actions
    SetSkyModel("Environment\\Sky\\LordaeronWinterSkyPink\\LordaeronWinterSkyPink.mdl")
endfunction

function InitTrig_Sky_Morning
    gg_trg_Sky_Morning = CreateTrigger()
    TriggerRegisterGameStateEventTimeOfDay(gg_trg_Sky_Morning, EQUAL, 6.)
    TriggerAddAction(gg_trg_Sky_Morning, function Trig_Sky_Morning_Actions)
endfunction
