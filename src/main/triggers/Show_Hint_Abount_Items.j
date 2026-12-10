trigger gg_trg_Show_Hint_Abount_Items = null

function Trig_Show_Hint_Abount_Items_Actions
    DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 15., "|cff32cd32Подсказка:|r")
    DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 15., "По умолчанию, если вы покупаете рецепт на предмет, то при достаточном количестве золота, вы получите его сразу. В сумму требуемого золота входят ваши предметы, необходимые для сборки!!!")
endfunction

function InitTrig_Show_Hint_Abount_Items
    gg_trg_Show_Hint_Abount_Items = CreateTrigger()
    TriggerRegisterTimerEventPeriodic(gg_trg_Show_Hint_Abount_Items, 600.)
    TriggerAddAction(gg_trg_Show_Hint_Abount_Items, function Trig_Show_Hint_Abount_Items_Actions)
endfunction
