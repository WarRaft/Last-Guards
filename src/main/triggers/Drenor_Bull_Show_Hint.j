trigger gg_trg_Drenor_Bull_Show_Hint = null

function Trig_Drenor_Bull_Show_Hint_Actions
    DisplayTextToForce(udg_Drenor_Bull_Hint_Player_Group, "Чтобы узнать количество накопленной Грог'Таром ярости, введи в чат команду \"|cff99ccff-rage/-r|r\".")
endfunction

function InitTrig_Drenor_Bull_Show_Hint
    gg_trg_Drenor_Bull_Show_Hint = CreateTrigger()
    DisableTrigger(gg_trg_Drenor_Bull_Show_Hint)
    TriggerRegisterTimerEventPeriodic(gg_trg_Drenor_Bull_Show_Hint, 120.)
    TriggerAddAction(gg_trg_Drenor_Bull_Show_Hint, function Trig_Drenor_Bull_Show_Hint_Actions)
endfunction
