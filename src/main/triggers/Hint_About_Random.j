trigger gg_trg_Hint_About_Random = null

function Trig_Hint_About_Random_Actions
    DisplayTextToForce(bj_FORCE_ALL_PLAYERS, "Вы можете выбрать случайного героя, написав в чат |cff99ccff-r/-random/-р/-рандом|r, и получить дополнительно |cFFFFFF00+250|r золота.")
endfunction

function InitTrig_Hint_About_Random
    gg_trg_Hint_About_Random = CreateTrigger()
    TriggerRegisterTimerEventSingle(gg_trg_Hint_About_Random, 13.)
    TriggerAddAction(gg_trg_Hint_About_Random, function Trig_Hint_About_Random_Actions)
endfunction
