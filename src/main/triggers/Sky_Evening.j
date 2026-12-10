trigger gg_trg_Sky_Evening = null

function Trig_Sky_Evening_Actions
    SetSkyModel("Environment\\Sky\\LordaeronFallSky\\LordaeronFallSky.mdl")
endfunction

function InitTrig_Sky_Evening
    gg_trg_Sky_Evening = CreateTrigger()
    TriggerRegisterGameStateEventTimeOfDay(gg_trg_Sky_Evening, EQUAL, 18.)
    TriggerAddAction(gg_trg_Sky_Evening, function Trig_Sky_Evening_Actions)
endfunction
