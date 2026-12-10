trigger gg_trg_Bone_Staff_Set_Summon_Ability_Level = null

function Trig_Bone_Staff_Set_Summon_Ability_Level_Conditions returns boolean
    return GetUnitTypeId(GetSummonedUnit()) == 'n01K' or GetUnitTypeId(GetSummonedUnit()) == 'n01L'
endfunction

function Trig_Bone_Staff_Set_Summon_Ability_Level_Actions
    if GetUnitTypeId(GetSummonedUnit()) == 'n01K' then
        SetUnitAbilityLevelSwapped('A0B6', GetSummonedUnit(), 2)
        SetUnitAbilityLevelSwapped('A0AW', GetSummonedUnit(), 2)
        SetUnitAbilityLevelSwapped('A0AX', GetSummonedUnit(), 2)
    endif
    if GetUnitTypeId(GetSummonedUnit()) == 'n01L' then
        SetUnitAbilityLevelSwapped('A0B6', GetSummonedUnit(), 3)
        SetUnitAbilityLevelSwapped('A0AW', GetSummonedUnit(), 3)
        SetUnitAbilityLevelSwapped('A0AX', GetSummonedUnit(), 3)
    endif
endfunction

function InitTrig_Bone_Staff_Set_Summon_Ability_Level
    gg_trg_Bone_Staff_Set_Summon_Ability_Level = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Bone_Staff_Set_Summon_Ability_Level, EVENT_PLAYER_UNIT_SUMMON)
    TriggerAddCondition(gg_trg_Bone_Staff_Set_Summon_Ability_Level, Condition(function Trig_Bone_Staff_Set_Summon_Ability_Level_Conditions))
    TriggerAddAction(gg_trg_Bone_Staff_Set_Summon_Ability_Level, function Trig_Bone_Staff_Set_Summon_Ability_Level_Actions)
endfunction
