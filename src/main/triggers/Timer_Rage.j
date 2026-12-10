trigger gg_trg_Timer_Rage = null

function Trig_Timer_last_Actions
    EnableTrigger(gg_trg_Sniatie_Rage)
endfunction

function InitTrig_Timer_Rage
    gg_trg_Timer_Rage = CreateTrigger()
    TriggerRegisterTimerExpireEvent(gg_trg_Timer_Rage, udg_GrogTarRageTimer)
    TriggerAddAction(gg_trg_Timer_Rage, function Trig_Timer_last_Actions)
endfunction
