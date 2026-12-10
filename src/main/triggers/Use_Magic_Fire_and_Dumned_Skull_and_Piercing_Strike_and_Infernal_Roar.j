trigger gg_trg_Use_Magic_Fire_and_Dumned_Skull_and_Piercing_Strike_and_Infernal_Roar = null

function Trig_Use_Magic_Fire_and_Dumned_Skull_and_Piercing_Strike_and_Infernal_Roar_Conditions returns boolean
    return udg_Nomer_samoi_volni == 8
endfunction

function Trig_Use_Magic_Fire_and_Dumned_Skull_and_Piercing_Strike_and_Infernal_Roar_Actions
    if GetUnitAbilityLevelSwapped('A09N', GetTriggerUnit()) > 0 and GetRandomInt(1, 2) == 3 and IsPlayerInForce(GetOwningPlayer(GetTriggerUnit()), udg_Players_Enemy_Group) and false then
        IssueTargetOrderById(GetTriggerUnit(), $D0201, GetAttacker())
    endif
    if GetUnitAbilityLevelSwapped('A09N', GetAttacker()) > 0 and GetRandomInt(1, 2) == 3 and IsPlayerInForce(GetOwningPlayer(GetAttacker()), udg_Players_Enemy_Group) and false then
        IssueTargetOrderById(GetAttacker(), $D0201, GetTriggerUnit())
    endif
    if GetUnitAbilityLevelSwapped('A0H0', GetTriggerUnit()) > 0 and GetRandomInt(1, 3) == 4 and IsPlayerInForce(GetOwningPlayer(GetTriggerUnit()), udg_Players_Enemy_Group) then
        IssueTargetOrderById(GetTriggerUnit(), $D027C, GetAttacker())
    endif
    if GetUnitAbilityLevelSwapped('A0H0', GetAttacker()) > 0 and GetRandomInt(1, 3) == 4 and IsPlayerInForce(GetOwningPlayer(GetAttacker()), udg_Players_Enemy_Group) then
        IssueTargetOrderById(GetAttacker(), $D027C, GetTriggerUnit())
    endif
    if GetUnitAbilityLevelSwapped('A0H7', GetTriggerUnit()) > 0 and GetRandomInt(1, 2) == 3 and IsPlayerInForce(GetOwningPlayer(GetTriggerUnit()), udg_Players_Enemy_Group) then
        IssueTargetOrderById(GetTriggerUnit(), $D0244, GetAttacker())
    endif
    if GetUnitAbilityLevelSwapped('A0H7', GetAttacker()) > 0 and GetRandomInt(1, 2) == 3 and IsPlayerInForce(GetOwningPlayer(GetAttacker()), udg_Players_Enemy_Group) then
        IssueTargetOrderById(GetAttacker(), $D0244, GetTriggerUnit())
    endif
    if GetUnitAbilityLevelSwapped('A0HB', GetTriggerUnit()) > 0 and GetRandomInt(1, 2) == 1 and IsPlayerInForce(GetOwningPlayer(GetTriggerUnit()), udg_Players_Enemy_Group) then
        IssuePointOrderById(GetTriggerUnit(), $D00FD, GetUnitX(GetAttacker()), GetUnitY(GetAttacker()))
    endif
    if GetUnitAbilityLevelSwapped('A0HB', GetAttacker()) > 0 and GetRandomInt(1, 3) == 1 and IsPlayerInForce(GetOwningPlayer(GetAttacker()), udg_Players_Enemy_Group) then
        IssuePointOrderById(GetAttacker(), $D00FD, GetUnitX(GetTriggerUnit()), GetUnitY(GetTriggerUnit()))
    endif
    if GetUnitAbilityLevelSwapped('A09R', GetTriggerUnit()) > 0 and GetRandomInt(1, 2) == 1 and IsPlayerInForce(GetOwningPlayer(GetTriggerUnit()), udg_Players_Enemy_Group) then
        IssueImmediateOrderById(GetTriggerUnit(), $D00C4)
    endif
    if GetUnitAbilityLevelSwapped('A09R', GetAttacker()) > 0 and GetRandomInt(1, 2) == 1 and IsPlayerInForce(GetOwningPlayer(GetAttacker()), udg_Players_Enemy_Group) then
        IssueImmediateOrderById(GetAttacker(), $D00C4)
    endif
endfunction

function InitTrig_Use_Magic_Fire_and_Dumned_Skull_and_Piercing_Strike_and_Infernal_Roar
    gg_trg_Use_Magic_Fire_and_Dumned_Skull_and_Piercing_Strike_and_Infernal_Roar = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Use_Magic_Fire_and_Dumned_Skull_and_Piercing_Strike_and_Infernal_Roar, EVENT_PLAYER_UNIT_ATTACKED)
    TriggerAddCondition(gg_trg_Use_Magic_Fire_and_Dumned_Skull_and_Piercing_Strike_and_Infernal_Roar, Condition(function Trig_Use_Magic_Fire_and_Dumned_Skull_and_Piercing_Strike_and_Infernal_Roar_Conditions))
    TriggerAddAction(gg_trg_Use_Magic_Fire_and_Dumned_Skull_and_Piercing_Strike_and_Infernal_Roar, function Trig_Use_Magic_Fire_and_Dumned_Skull_and_Piercing_Strike_and_Infernal_Roar_Actions)
endfunction
