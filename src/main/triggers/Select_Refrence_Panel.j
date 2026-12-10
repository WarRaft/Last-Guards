trigger gg_trg_Select_Refrence_Panel = null

function Trig_Select_Refrence_Panel_Actions
    if GetLocalPlayer() == GetTriggerPlayer() then
        ClearSelection()
    endif
endfunction

function Trig_Select_Refrence_Panel_Conditions returns boolean
    return GetUnitTypeId(GetTriggerUnit()) == 'h00C' and GetTriggerPlayer() != GetOwningPlayer(GetTriggerUnit())
endfunction

function InitTrig_Select_Refrence_Panel
    integer index = 0
    gg_trg_Select_Refrence_Panel = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Select_Refrence_Panel, Player(index), EVENT_PLAYER_UNIT_SELECTED, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Select_Refrence_Panel, Condition(function Trig_Select_Refrence_Panel_Conditions))
    TriggerAddAction(gg_trg_Select_Refrence_Panel, function Trig_Select_Refrence_Panel_Actions)
endfunction
