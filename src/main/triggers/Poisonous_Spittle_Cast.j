trigger gg_trg_Poisonous_Spittle_Cast = null

function Trig_Poisonous_Spittle_Cast_Conditions returns boolean
    return GetUnitTypeId(GetAttacker()) == 'n00R' and GetRandomInt(1, 6) == 1
endfunction

function Trig_Poisonous_Spittle_Cast_Actions
    IssueTargetOrderById(GetAttacker(), $D02B6, GetTriggerUnit())
endfunction

function InitTrig_Poisonous_Spittle_Cast
    integer index = 0
    gg_trg_Poisonous_Spittle_Cast = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Poisonous_Spittle_Cast, Player(index), EVENT_PLAYER_UNIT_ATTACKED, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Poisonous_Spittle_Cast, Condition(function Trig_Poisonous_Spittle_Cast_Conditions))
    TriggerAddAction(gg_trg_Poisonous_Spittle_Cast, function Trig_Poisonous_Spittle_Cast_Actions)
endfunction
