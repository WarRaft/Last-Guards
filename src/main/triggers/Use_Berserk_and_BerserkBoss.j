trigger gg_trg_Use_Berserk_and_BerserkBoss = null

function Trig_Use_Berserk_and_BerserkBoss_Conditions returns boolean
    return udg_Nomer_samoi_volni == 6
endfunction

function Trig_Use_Berserk_and_BerserkBoss_Actions
    if GetUnitAbilityLevelSwapped('A098', GetTriggerUnit()) > 0 and GetRandomInt(1, 2) == 1 and IsPlayerInForce(GetOwningPlayer(GetTriggerUnit()), udg_Players_Enemy_Group) then
        IssueImmediateOrderById(GetTriggerUnit(), $D0084)
    endif
    if GetUnitAbilityLevelSwapped('A098', GetAttacker()) > 0 and GetRandomInt(1, 2) == 1 and IsPlayerInForce(GetOwningPlayer(GetAttacker()), udg_Players_Enemy_Group) then
        IssueImmediateOrderById(GetAttacker(), $D0084)
    endif
    if GetUnitAbilityLevelSwapped('A0EC', GetTriggerUnit()) > 0 and GetRandomInt(1, 2) == 1 and IsPlayerInForce(GetOwningPlayer(GetTriggerUnit()), udg_Players_Enemy_Group) then
        IssueImmediateOrderById(GetTriggerUnit(), $D0084)
    endif
    if GetUnitAbilityLevelSwapped('A0EC', GetAttacker()) > 0 and GetRandomInt(1, 2) == 1 and IsPlayerInForce(GetOwningPlayer(GetAttacker()), udg_Players_Enemy_Group) then
        IssueImmediateOrderById(GetAttacker(), $D0084)
    endif
endfunction

function InitTrig_Use_Berserk_and_BerserkBoss
    gg_trg_Use_Berserk_and_BerserkBoss = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Use_Berserk_and_BerserkBoss, EVENT_PLAYER_UNIT_ATTACKED)
    TriggerAddCondition(gg_trg_Use_Berserk_and_BerserkBoss, Condition(function Trig_Use_Berserk_and_BerserkBoss_Conditions))
    TriggerAddAction(gg_trg_Use_Berserk_and_BerserkBoss, function Trig_Use_Berserk_and_BerserkBoss_Actions)
endfunction
