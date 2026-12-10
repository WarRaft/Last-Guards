trigger gg_trg_Use_Heal_and_HealingWave_and_PowerOfCursed_and_Entangle = null

function Trig_Use_Heal_and_HealingWave_and_PowerOfCursed_and_Entangle_Conditions returns boolean
    return udg_Nomer_samoi_volni == 6
endfunction

function Trig_Use_Heal_and_HealingWave_and_PowerOfCursed_and_Entangle_Func002001002 returns boolean
    return IsPlayerInForce(GetOwningPlayer(GetFilterUnit()), udg_Players_Enemy_Group)
endfunction

function Trig_Use_Heal_and_HealingWave_and_PowerOfCursed_and_Entangle_Func002Func001Func001002001003 returns boolean
    return GetBooleanAnd(IsUnitAliveBJ(GetFilterUnit()), GetBooleanAnd(GetBooleanAnd(IsUnitType(GetFilterUnit(), UNIT_TYPE_MAGIC_IMMUNE) == false != null, GetUnitStateSwap(UNIT_STATE_LIFE, GetFilterUnit()) < GetUnitStateSwap(UNIT_STATE_MAX_LIFE, GetFilterUnit()) * .9), IsPlayerAlly(GetOwningPlayer(GetFilterUnit()), GetOwningPlayer(GetEnumUnit()))))
endfunction

function Trig_Use_Heal_and_HealingWave_and_PowerOfCursed_and_Entangle_Func002Func002Func001002001003 returns boolean
    return GetBooleanAnd(IsUnitAliveBJ(GetFilterUnit()), GetBooleanAnd(GetBooleanAnd(IsUnitType(GetFilterUnit(), UNIT_TYPE_MAGIC_IMMUNE) == false != null, GetUnitStateSwap(UNIT_STATE_LIFE, GetFilterUnit()) < GetUnitStateSwap(UNIT_STATE_MAX_LIFE, GetFilterUnit()) * .6), IsPlayerAlly(GetOwningPlayer(GetFilterUnit()), GetOwningPlayer(GetEnumUnit()))))
endfunction

function Trig_Use_Heal_and_HealingWave_and_PowerOfCursed_and_Entangle_Func002Func003Func001002001003 returns boolean
    return GetBooleanAnd(IsUnitAliveBJ(GetFilterUnit()), GetBooleanAnd(IsUnitType(GetFilterUnit(), UNIT_TYPE_MAGIC_IMMUNE) == false != null, IsPlayerAlly(GetOwningPlayer(GetFilterUnit()), GetOwningPlayer(GetEnumUnit()))))
endfunction

function Trig_Use_Heal_and_HealingWave_and_PowerOfCursed_and_Entangle_Func002Func004Func001002001003 returns boolean
    return GetBooleanAnd(IsUnitAliveBJ(GetFilterUnit()), GetBooleanAnd(IsUnitType(GetFilterUnit(), UNIT_TYPE_MAGIC_IMMUNE) == false != null, IsPlayerEnemy(GetOwningPlayer(GetFilterUnit()), GetOwningPlayer(GetEnumUnit()))))
endfunction

function Trig_Use_Heal_and_HealingWave_and_PowerOfCursed_and_Entangle_Func002A
    if GetUnitAbilityLevelSwapped('A097', GetEnumUnit()) > 0 then
        udg_Temp_Unit = GroupPickRandomUnit(GetUnitsInRangeOfLocMatching(500., GetUnitLoc(GetEnumUnit()), Condition(function Trig_Use_Heal_and_HealingWave_and_PowerOfCursed_and_Entangle_Func002Func001Func001002001003)))
        if udg_Temp_Unit != null then
            IssueTargetOrderById(GetEnumUnit(), $D005F, udg_Temp_Unit)
        endif
    endif
    if GetUnitAbilityLevelSwapped('A099', GetEnumUnit()) > 0 and GetRandomInt(1, 2) == 1 then
        udg_Temp_Unit = GroupPickRandomUnit(GetUnitsInRangeOfLocMatching(700., GetUnitLoc(GetEnumUnit()), Condition(function Trig_Use_Heal_and_HealingWave_and_PowerOfCursed_and_Entangle_Func002Func002Func001002001003)))
        if udg_Temp_Unit != null then
            IssueTargetOrderById(GetEnumUnit(), $D0215, udg_Temp_Unit)
        endif
    endif
    if GetUnitAbilityLevelSwapped('A09C', GetEnumUnit()) > 0 and GetRandomInt(1, 2) == 1 then
        udg_Temp_Unit = GroupPickRandomUnit(GetUnitsInRangeOfLocMatching(700., GetUnitLoc(GetEnumUnit()), Condition(function Trig_Use_Heal_and_HealingWave_and_PowerOfCursed_and_Entangle_Func002Func003Func001002001003)))
        if udg_Temp_Unit != null then
            IssueTargetOrderById(GetEnumUnit(), $D0062, udg_Temp_Unit)
        endif
    endif
    if GetUnitAbilityLevelSwapped('A0E8', GetEnumUnit()) > 0 and GetRandomInt(1, 2) == 1 then
        udg_Temp_Unit = GroupPickRandomUnit(GetUnitsInRangeOfLocMatching(800., GetUnitLoc(GetEnumUnit()), Condition(function Trig_Use_Heal_and_HealingWave_and_PowerOfCursed_and_Entangle_Func002Func004Func001002001003)))
        if udg_Temp_Unit != null then
            IssuePointOrderById(GetEnumUnit(), $D0079, GetUnitX(udg_Temp_Unit), GetUnitY(udg_Temp_Unit))
        endif
    endif
endfunction

function Trig_Use_Heal_and_HealingWave_and_PowerOfCursed_and_Entangle_Actions
    ForGroupBJ(GetUnitsInRectMatching(bj_mapInitialPlayableArea, Condition(function Trig_Use_Heal_and_HealingWave_and_PowerOfCursed_and_Entangle_Func002001002)), function Trig_Use_Heal_and_HealingWave_and_PowerOfCursed_and_Entangle_Func002A)
endfunction

function InitTrig_Use_Heal_and_HealingWave_and_PowerOfCursed_and_Entangle
    gg_trg_Use_Heal_and_HealingWave_and_PowerOfCursed_and_Entangle = CreateTrigger()
    TriggerRegisterTimerEventPeriodic(gg_trg_Use_Heal_and_HealingWave_and_PowerOfCursed_and_Entangle, 1.)
    TriggerAddCondition(gg_trg_Use_Heal_and_HealingWave_and_PowerOfCursed_and_Entangle, Condition(function Trig_Use_Heal_and_HealingWave_and_PowerOfCursed_and_Entangle_Conditions))
    TriggerAddAction(gg_trg_Use_Heal_and_HealingWave_and_PowerOfCursed_and_Entangle, function Trig_Use_Heal_and_HealingWave_and_PowerOfCursed_and_Entangle_Actions)
endfunction
