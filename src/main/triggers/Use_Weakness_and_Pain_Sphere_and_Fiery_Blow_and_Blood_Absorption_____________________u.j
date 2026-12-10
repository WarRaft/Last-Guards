trigger gg_trg_Use_Weakness_and_Pain_Sphere_and_Fiery_Blow_and_Blood_Absorption_____________________u = null

function Trig_Use_Weakness_and_Pain_Sphere_and_Fiery_Blow_and_Blood_Absorption_____________________u_Conditions returns boolean
    return udg_Nomer_samoi_volni == 9
endfunction

function Trig_Use_Weakness_and_Pain_Sphere_and_Fiery_Blow_and_Blood_Absorption_____________________u_Actions
    if GetUnitAbilityLevelSwapped('A0ES', GetTriggerUnit()) > 0 and GetRandomInt(1, 3) == 1 and IsPlayerInForce(GetOwningPlayer(GetTriggerUnit()), udg_Players_Enemy_Group) then
        IssueTargetOrderById(GetTriggerUnit(), $D00DE, GetAttacker())
    endif
    if GetUnitAbilityLevelSwapped('A0ES', GetAttacker()) > 0 and GetRandomInt(1, 3) == 1 and IsPlayerInForce(GetOwningPlayer(GetAttacker()), udg_Players_Enemy_Group) then
        IssueTargetOrderById(GetAttacker(), $D00DE, GetTriggerUnit())
    endif
    if GetUnitAbilityLevelSwapped('A0FJ', GetTriggerUnit()) > 0 and GetRandomInt(1, 3) == 4 and IsPlayerInForce(GetOwningPlayer(GetTriggerUnit()), udg_Players_Enemy_Group) then
        IssueTargetOrderById(GetTriggerUnit(), $D0079, GetAttacker())
    endif
    if GetUnitAbilityLevelSwapped('A0FJ', GetAttacker()) > 0 and GetRandomInt(1, 3) == 4 and IsPlayerInForce(GetOwningPlayer(GetAttacker()), udg_Players_Enemy_Group) then
        IssueTargetOrderById(GetAttacker(), $D0079, GetTriggerUnit())
    endif
    if GetUnitAbilityLevelSwapped('A0GK', GetTriggerUnit()) > 0 and GetRandomInt(1, 5) == 1 and IsPlayerInForce(GetOwningPlayer(GetTriggerUnit()), udg_Players_Enemy_Group) then
        IssueTargetOrderById(GetTriggerUnit(), $D0079, GetAttacker())
    endif
    if GetUnitAbilityLevelSwapped('A0GK', GetAttacker()) > 0 and GetRandomInt(1, 2) == 1 and IsPlayerInForce(GetOwningPlayer(GetAttacker()), udg_Players_Enemy_Group) then
        IssueTargetOrderById(GetAttacker(), $D0079, GetTriggerUnit())
    endif
    if GetUnitAbilityLevelSwapped('A0GQ', GetTriggerUnit()) > 0 and GetRandomInt(1, 3) == 1 and IsPlayerInForce(GetOwningPlayer(GetTriggerUnit()), udg_Players_Enemy_Group) then
        IssueImmediateOrderById(GetTriggerUnit(), $D0080)
    endif
    if GetUnitAbilityLevelSwapped('A0GQ', GetAttacker()) > 0 and GetRandomInt(1, 3) == 1 and IsPlayerInForce(GetOwningPlayer(GetAttacker()), udg_Players_Enemy_Group) then
        IssueImmediateOrderById(GetAttacker(), $D0080)
    endif
endfunction

function InitTrig_Use_Weakness_and_Pain_Sphere_and_Fiery_Blow_and_Blood_Absorption_____________________u
    gg_trg_Use_Weakness_and_Pain_Sphere_and_Fiery_Blow_and_Blood_Absorption_____________________u = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Use_Weakness_and_Pain_Sphere_and_Fiery_Blow_and_Blood_Absorption_____________________u, EVENT_PLAYER_UNIT_ATTACKED)
    TriggerAddCondition(gg_trg_Use_Weakness_and_Pain_Sphere_and_Fiery_Blow_and_Blood_Absorption_____________________u, Condition(function Trig_Use_Weakness_and_Pain_Sphere_and_Fiery_Blow_and_Blood_Absorption_____________________u_Conditions))
    TriggerAddAction(gg_trg_Use_Weakness_and_Pain_Sphere_and_Fiery_Blow_and_Blood_Absorption_____________________u, function Trig_Use_Weakness_and_Pain_Sphere_and_Fiery_Blow_and_Blood_Absorption_____________________u_Actions)
endfunction
