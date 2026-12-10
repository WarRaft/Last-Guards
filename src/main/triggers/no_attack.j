trigger gg_trg_no_attack = null

function Trig_no_attack_Conditions returns boolean
    return IsUnitAlly(GetTriggerUnit(), GetOwningPlayer(GetAttacker()))
endfunction

function Trig_no_attack_Actions
    IssueImmediateOrderById(GetAttacker(), $D0004)
endfunction

function InitTrig_no_attack
    gg_trg_no_attack = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_no_attack, EVENT_PLAYER_UNIT_ATTACKED)
    TriggerAddCondition(gg_trg_no_attack, Condition(function Trig_no_attack_Conditions))
    TriggerAddAction(gg_trg_no_attack, function Trig_no_attack_Actions)
endfunction
