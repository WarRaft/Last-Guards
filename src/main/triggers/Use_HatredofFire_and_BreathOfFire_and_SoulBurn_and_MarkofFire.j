trigger gg_trg_Use_HatredofFire_and_BreathOfFire_and_SoulBurn_and_MarkofFire = null

function Trig_Use_HatredofFire_and_BreathOfFire_and_SoulBurn_and_MarkofFire_Conditions returns boolean
    return udg_Nomer_samoi_volni == $A
endfunction

function Trig_Use_HatredofFire_and_BreathOfFire_and_SoulBurn_and_MarkofFire_Actions
    if GetUnitAbilityLevelSwapped('A0A0', GetTriggerUnit()) > 0 and GetRandomInt(1, 2) == 1 and IsPlayerInForce(GetOwningPlayer(GetTriggerUnit()), udg_Players_Enemy_Group) then
        IssueImmediateOrderById(GetTriggerUnit(), $D00C4)
    endif
    if GetUnitAbilityLevelSwapped('A0A0', GetAttacker()) > 0 and GetRandomInt(1, 2) == 1 and IsPlayerInForce(GetOwningPlayer(GetAttacker()), udg_Players_Enemy_Group) then
        IssueImmediateOrderById(GetAttacker(), $D00C4)
    endif
    if GetUnitAbilityLevelSwapped('A0HL', GetTriggerUnit()) > 0 and GetRandomInt(1, 3) == 1 and IsPlayerInForce(GetOwningPlayer(GetTriggerUnit()), udg_Players_Enemy_Group) then
        IssueTargetOrderById(GetTriggerUnit(), $D0278, GetAttacker())
    endif
    if GetUnitAbilityLevelSwapped('A0HL', GetAttacker()) > 0 and GetRandomInt(1, 2) == 1 and IsPlayerInForce(GetOwningPlayer(GetAttacker()), udg_Players_Enemy_Group) then
        IssueTargetOrderById(GetAttacker(), $D0278, GetTriggerUnit())
    endif
    if GetUnitAbilityLevelSwapped('A0HP', GetTriggerUnit()) > 0 and GetRandomInt(1, 2) == 1 and IsPlayerInForce(GetOwningPlayer(GetTriggerUnit()), udg_Players_Enemy_Group) then
        IssueTargetOrderById(GetTriggerUnit(), $D02BC, GetAttacker())
    endif
    if GetUnitAbilityLevelSwapped('A0HP', GetAttacker()) > 0 and GetRandomInt(1, 3) == 1 and IsPlayerInForce(GetOwningPlayer(GetAttacker()), udg_Players_Enemy_Group) then
        IssueTargetOrderById(GetAttacker(), $D02BC, GetTriggerUnit())
    endif
    if GetUnitAbilityLevelSwapped('A0HT', GetTriggerUnit()) > 0 and GetRandomInt(1, 2) == 1 and IsPlayerInForce(GetOwningPlayer(GetTriggerUnit()), udg_Players_Enemy_Group) then
        IssuePointOrderById(GetTriggerUnit(), $D00EA, GetUnitX(GetAttacker()), GetUnitY(GetAttacker()))
    endif
    if GetUnitAbilityLevelSwapped('A0HT', GetAttacker()) > 0 and GetRandomInt(1, 2) == 1 and IsPlayerInForce(GetOwningPlayer(GetAttacker()), udg_Players_Enemy_Group) then
        IssuePointOrderById(GetAttacker(), $D00EA, GetUnitX(GetTriggerUnit()), GetUnitY(GetTriggerUnit()))
    endif
endfunction

function InitTrig_Use_HatredofFire_and_BreathOfFire_and_SoulBurn_and_MarkofFire
    gg_trg_Use_HatredofFire_and_BreathOfFire_and_SoulBurn_and_MarkofFire = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Use_HatredofFire_and_BreathOfFire_and_SoulBurn_and_MarkofFire, EVENT_PLAYER_UNIT_ATTACKED)
    TriggerAddCondition(gg_trg_Use_HatredofFire_and_BreathOfFire_and_SoulBurn_and_MarkofFire, Condition(function Trig_Use_HatredofFire_and_BreathOfFire_and_SoulBurn_and_MarkofFire_Conditions))
    TriggerAddAction(gg_trg_Use_HatredofFire_and_BreathOfFire_and_SoulBurn_and_MarkofFire, function Trig_Use_HatredofFire_and_BreathOfFire_and_SoulBurn_and_MarkofFire_Actions)
endfunction
