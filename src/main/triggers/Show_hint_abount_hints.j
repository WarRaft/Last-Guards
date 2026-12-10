trigger gg_trg_Show_hint_abount_hints = null

function Trig_Show_hint_abount_hints_Actions
    DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 15., "Советуем просмотреть все игровые команды в меню Инфо (|Cfffed312F9|r)")
endfunction

function InitTrig_Show_hint_abount_hints
    gg_trg_Show_hint_abount_hints = CreateTrigger()
    TriggerRegisterTimerEventSingle(gg_trg_Show_hint_abount_hints, 120.)
    TriggerRegisterTimerEventSingle(gg_trg_Show_hint_abount_hints, 600.)
    TriggerAddAction(gg_trg_Show_hint_abount_hints, function Trig_Show_hint_abount_hints_Actions)
endfunction
