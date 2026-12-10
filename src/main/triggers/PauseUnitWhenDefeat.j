trigger gg_trg_PauseUnitWhenDefeat = null

function Trig_PauseUnitWhenDefeat_Func001A
    if 1 + GetPlayerId(GetOwningPlayer(GetEnumUnit())) <= 9 then
        KillUnit(GetEnumUnit())
    endif
endfunction

function Trig_PauseUnitWhenDefeat_Actions
    ForGroupBJ(GetUnitsInRectAll(bj_mapInitialPlayableArea), function Trig_PauseUnitWhenDefeat_Func001A)
endfunction

function InitTrig_PauseUnitWhenDefeat
    gg_trg_PauseUnitWhenDefeat = CreateTrigger()
    DisableTrigger(gg_trg_PauseUnitWhenDefeat)
    TriggerRegisterTimerEventPeriodic(gg_trg_PauseUnitWhenDefeat, .05)
    TriggerAddAction(gg_trg_PauseUnitWhenDefeat, function Trig_PauseUnitWhenDefeat_Actions)
endfunction
