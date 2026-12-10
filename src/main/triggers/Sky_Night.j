trigger gg_trg_Sky_Night = null

function Trig_Sky_Night_Actions
    SetSkyModel("Environment\\Sky\\FelwoodSky\\FelwoodSky.mdl")
endfunction

function InitTrig_Sky_Night
    gg_trg_Sky_Night = CreateTrigger()
    TriggerRegisterGameStateEventTimeOfDay(gg_trg_Sky_Night, EQUAL, .0)
    TriggerAddAction(gg_trg_Sky_Night, function Trig_Sky_Night_Actions)
endfunction
