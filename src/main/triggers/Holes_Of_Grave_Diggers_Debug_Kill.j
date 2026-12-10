trigger gg_trg_Holes_Of_Grave_Diggers_Debug_Kill = null

function Trig_Holes_Of_Grave_Diggers_Debug_Kill_Actions
    RemoveUnit(GetDyingUnit())
    FlushChildHashtable(udg_hash, GetHandleId(GetDyingUnit()))
endfunction

function Trig_Holes_Of_Grave_Diggers_Debug_Kill_Conditions returns boolean
    return GetUnitTypeId(GetDyingUnit()) == 'u00H'
endfunction

function InitTrig_Holes_Of_Grave_Diggers_Debug_Kill
    integer index = 0
    gg_trg_Holes_Of_Grave_Diggers_Debug_Kill = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Holes_Of_Grave_Diggers_Debug_Kill, Player(index), EVENT_PLAYER_UNIT_DEATH, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Holes_Of_Grave_Diggers_Debug_Kill, Condition(function Trig_Holes_Of_Grave_Diggers_Debug_Kill_Conditions))
    TriggerAddAction(gg_trg_Holes_Of_Grave_Diggers_Debug_Kill, function Trig_Holes_Of_Grave_Diggers_Debug_Kill_Actions)
endfunction
