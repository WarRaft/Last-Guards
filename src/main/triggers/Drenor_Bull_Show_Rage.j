trigger gg_trg_Drenor_Bull_Show_Rage = null

function Trig_Drenor_Bull_Show_Rage_Conditions returns boolean
    return IsPlayerInForce(GetTriggerPlayer(), udg_Drenor_Bull_Hint_Player_Group)
endfunction

function Trig_Drenor_Bull_Show_Rage_Actions
    if udg_GrorTar != null and GetUnitAbilityLevelSwapped('A0B2', udg_GrorTar) > 0 then
        DisplayTextToForce(GetForceOfPlayer(GetTriggerPlayer()), "Ярость Грог'Тара: |cFFF0692D" + (I2S(udg_DrenorBugaiRage) + ("|r ( максимум: |cFFF0692D" + (I2S(GetUnitAbilityLevelSwapped('A0B2', udg_GrorTar) * '}' + GetUnitAbilityLevelSwapped('A0AZ', udg_GrorTar) * 75) + "|r)"))))
    else
        DisplayTextToForce(GetForceOfPlayer(GetTriggerPlayer()), "Ярость Грог'Тара: |cFFF0692D" + ("0" + ("|r ( максимум: |cFFF0692D" + "0|r)")))
    endif
endfunction

function InitTrig_Drenor_Bull_Show_Rage
    integer index = 0
    gg_trg_Drenor_Bull_Show_Rage = CreateTrigger()
    DisableTrigger(gg_trg_Drenor_Bull_Show_Rage)
    loop
        TriggerRegisterPlayerChatEvent(gg_trg_Drenor_Bull_Show_Rage, Player(index), "-rage", true)
        TriggerRegisterPlayerChatEvent(gg_trg_Drenor_Bull_Show_Rage, Player(index), "-r", true)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Drenor_Bull_Show_Rage, Condition(function Trig_Drenor_Bull_Show_Rage_Conditions))
    TriggerAddAction(gg_trg_Drenor_Bull_Show_Rage, function Trig_Drenor_Bull_Show_Rage_Actions)
endfunction
