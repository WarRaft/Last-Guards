trigger gg_trg_PauseUnitWhenWin = null

function Trig_PauseUnitWhenWin_Actions
    if 1 + GetPlayerId(GetOwningPlayer(GetEnteringUnit())) >= $A and 1 + GetPlayerId(GetOwningPlayer(GetEnteringUnit())) <= $F then
        KillUnit(GetEnteringUnit())
    endif
    if 1 + GetPlayerId(GetOwningPlayer(GetEnteringUnit())) <= 9 then
        PauseUnit(GetEnteringUnit(), true)
    endif
endfunction

function InitTrig_PauseUnitWhenWin
    gg_trg_PauseUnitWhenWin = CreateTrigger()
    DisableTrigger(gg_trg_PauseUnitWhenWin)
    TriggerRegisterEnterRectSimple(gg_trg_PauseUnitWhenWin, bj_mapInitialPlayableArea)
    TriggerAddAction(gg_trg_PauseUnitWhenWin, function Trig_PauseUnitWhenWin_Actions)
endfunction
