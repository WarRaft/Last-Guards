trigger gg_trg_BeetleCorpseBurrowCast = null

function Trig_BeetleCorpseBurrowCast_Actions
    IssueImmediateOrderById(GetTriggerUnit(), $D0235)
endfunction

function Trig_BeetleCorpseBurrowCast_Conditions returns boolean
    return GetUnitTypeId(GetTriggerUnit()) == 'u004' or GetUnitTypeId(GetTriggerUnit()) == 'u00D' and 50. > GetUnitState(GetTriggerUnit(), UNIT_STATE_LIFE) / GetUnitState(GetTriggerUnit(), UNIT_STATE_MAX_LIFE) * 'd'
endfunction

function InitTrig_BeetleCorpseBurrowCast
    integer index = 0
    gg_trg_BeetleCorpseBurrowCast = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_BeetleCorpseBurrowCast, Player(index), EVENT_PLAYER_UNIT_ATTACKED, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_BeetleCorpseBurrowCast, Condition(function Trig_BeetleCorpseBurrowCast_Conditions))
    TriggerAddAction(gg_trg_BeetleCorpseBurrowCast, function Trig_BeetleCorpseBurrowCast_Actions)
endfunction
