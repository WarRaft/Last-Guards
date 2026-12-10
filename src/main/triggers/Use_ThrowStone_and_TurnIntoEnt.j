trigger gg_trg_Use_ThrowStone_and_TurnIntoEnt = null

function Trig_Use_ThrowStone_and_TurnIntoEnt_Conditions returns boolean
    return udg_Nomer_samoi_volni == 5
endfunction

function Trig_Use_ThrowStone_and_TurnIntoEnt_Actions
    if GetUnitAbilityLevelSwapped('A094', GetTriggerUnit()) > 0 and GetRandomInt(1, 2) == 1 and IsPlayerInForce(GetOwningPlayer(GetTriggerUnit()), udg_Players_Enemy_Group) then
        IssueTargetOrderById(GetTriggerUnit(), $D011C, GetAttacker())
    endif
    if GetUnitAbilityLevelSwapped('A094', GetAttacker()) > 0 and GetRandomInt(1, 2) == 1 and IsPlayerInForce(GetOwningPlayer(GetAttacker()), udg_Players_Enemy_Group) then
        IssueTargetOrderById(GetAttacker(), $D011C, GetTriggerUnit())
    endif
endfunction

function InitTrig_Use_ThrowStone_and_TurnIntoEnt
    gg_trg_Use_ThrowStone_and_TurnIntoEnt = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Use_ThrowStone_and_TurnIntoEnt, EVENT_PLAYER_UNIT_ATTACKED)
    TriggerAddCondition(gg_trg_Use_ThrowStone_and_TurnIntoEnt, Condition(function Trig_Use_ThrowStone_and_TurnIntoEnt_Conditions))
    TriggerAddAction(gg_trg_Use_ThrowStone_and_TurnIntoEnt, function Trig_Use_ThrowStone_and_TurnIntoEnt_Actions)
endfunction
