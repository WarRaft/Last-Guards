trigger gg_trg_Show_hint_abount_reference_panel = null

function Trig_Show_hint_abount_reference_panel_Actions
    DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 15., "Вы можете воспользоваться дополнительной информацией в Панели Справки (|Cfffed312F8|r)")
endfunction

function InitTrig_Show_hint_abount_reference_panel
    gg_trg_Show_hint_abount_reference_panel = CreateTrigger()
    TriggerRegisterTimerEventSingle(gg_trg_Show_hint_abount_reference_panel, 200.)
    TriggerRegisterTimerEventSingle(gg_trg_Show_hint_abount_reference_panel, 1200.)
    TriggerAddAction(gg_trg_Show_hint_abount_reference_panel, function Trig_Show_hint_abount_reference_panel_Actions)
endfunction
