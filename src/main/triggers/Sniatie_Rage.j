trigger gg_trg_Sniatie_Rage = null

function Trig_Sniatie_Rage_Action
    if udg_DrenorBugaiRage >= 20 then
        udg_DrenorBugaiRage = udg_DrenorBugaiRage - 20
        SetAttackSpeedAbilityLevel(udg_GrorTar, -4)
    else
        udg_Temp_Integer[0] = '}' * GetUnitAbilityLevel(udg_GrorTar, 'A0B2') + 75 * GetUnitAbilityLevel(udg_GrorTar, 'A0AZ')
        SetAttackSpeedAbilityLevel(udg_GrorTar, -udg_DrenorBugaiRage / 5)
        udg_DrenorBugaiRage = 0
    endif
endfunction

function InitTrig_Sniatie_Rage
    gg_trg_Sniatie_Rage = CreateTrigger()
    TriggerRegisterTimerEvent(gg_trg_Sniatie_Rage, 3., true)
    TriggerAddAction(gg_trg_Sniatie_Rage, function Trig_Sniatie_Rage_Action)
    DisableTrigger(gg_trg_Sniatie_Rage)
endfunction
