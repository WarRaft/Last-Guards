trigger gg_trg_Player_Fast_Purchase_System = null

function Trig_Player_Fast_Purchase_System_Actions
    unit caster = GetTriggerUnit()
    integer pid = GetPlayerId(GetOwningPlayer(caster)) + 1
    if GetIssuedOrderId() == $D0057 then
        udg_Boolean_Player_Fast_Purchase[pid] = true
    endif
    if GetIssuedOrderId() == $D0058 then
        udg_Boolean_Player_Fast_Purchase[pid] = false
    endif
endfunction

function Trig_Player_Fast_Purchase_System_Conditions returns boolean
    return GetUnitAbilityLevel(GetTriggerUnit(), 'A0MG') > 0
endfunction

function InitTrig_Player_Fast_Purchase_System
    integer index = 0
    gg_trg_Player_Fast_Purchase_System = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Player_Fast_Purchase_System, Player(index), EVENT_PLAYER_UNIT_ISSUED_ORDER, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Player_Fast_Purchase_System, Condition(function Trig_Player_Fast_Purchase_System_Conditions))
    TriggerAddAction(gg_trg_Player_Fast_Purchase_System, function Trig_Player_Fast_Purchase_System_Actions)
endfunction
