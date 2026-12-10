trigger gg_trg_Respawnlol = null

function Trig_Respawnlol_Actions
    ConditionalTriggerExecute(gg_trg_Ranger_Load)
endfunction

function InitTrig_Respawnlol
    gg_trg_Respawnlol = CreateTrigger()
    TriggerRegisterTimerEventSingle(gg_trg_Respawnlol, 5)
    TriggerAddAction(gg_trg_Respawnlol, function Trig_Respawnlol_Actions)
endfunction
