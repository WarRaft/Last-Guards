trigger gg_trg_UnSelectedDummyRedMark = null

function Trig_UnSelectedDummyRedMark_Actions
    if GetLocalPlayer() == GetTriggerPlayer() then
        ClearSelection()
    endif
endfunction

function Trig_UnSelectedDummyRedMark_Conditions returns boolean
    return GetUnitTypeId(GetTriggerUnit()) == 'n01M'
endfunction

function InitTrig_UnSelectedDummyRedMark
    integer index = 0
    gg_trg_UnSelectedDummyRedMark = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_UnSelectedDummyRedMark, Player(index), EVENT_PLAYER_UNIT_SELECTED, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_UnSelectedDummyRedMark, Condition(function Trig_UnSelectedDummyRedMark_Conditions))
    TriggerAddAction(gg_trg_UnSelectedDummyRedMark, function Trig_UnSelectedDummyRedMark_Actions)
endfunction
