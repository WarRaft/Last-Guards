trigger gg_trg_Use_Blink_Strike_and_Dumned_Skull_and_Weakness_of_Emptiness_and_Search_Victim_BH = null

function Trig_Use_Blink_Strike_and_Dumned_Skull_and_Weakness_of_Emptiness_and_Search_Victim_BH_Conditions returns boolean
    return udg_Nomer_samoi_volni == 8
endfunction

function Trig_Use_Blink_Strike_and_Dumned_Skull_and_Weakness_of_Emptiness_and_Search_Victim_BH_Func002001002 returns boolean
    return IsPlayerInForce(GetOwningPlayer(GetFilterUnit()), udg_Players_Enemy_Group)
endfunction

function Trig_Use_Blink_Strike_and_Dumned_Skull_and_Weakness_of_Emptiness_and_Search_Victim_BH_Func002Func001Func001002001003 returns boolean
    return GetBooleanAnd(IsUnitAliveBJ(GetFilterUnit()), GetBooleanAnd(IsUnitType(GetFilterUnit(), UNIT_TYPE_MAGIC_IMMUNE) == false != null, IsPlayerEnemy(GetOwningPlayer(GetFilterUnit()), GetOwningPlayer(GetEnumUnit()))))
endfunction

function Trig_Use_Blink_Strike_and_Dumned_Skull_and_Weakness_of_Emptiness_and_Search_Victim_BH_Func002Func002Func001002001003 returns boolean
    return GetBooleanAnd(IsUnitAliveBJ(GetFilterUnit()), GetBooleanAnd(IsUnitType(GetFilterUnit(), UNIT_TYPE_MAGIC_IMMUNE) == false != null, IsPlayerEnemy(GetOwningPlayer(GetFilterUnit()), GetOwningPlayer(GetEnumUnit()))))
endfunction

function Trig_Use_Blink_Strike_and_Dumned_Skull_and_Weakness_of_Emptiness_and_Search_Victim_BH_Func002Func003Func001002001003 returns boolean
    return GetBooleanAnd(IsUnitAliveBJ(GetFilterUnit()), GetBooleanAnd(IsUnitType(GetFilterUnit(), UNIT_TYPE_MAGIC_IMMUNE) == false != null, IsPlayerEnemy(GetOwningPlayer(GetFilterUnit()), GetOwningPlayer(GetEnumUnit()))))
endfunction

function Trig_Use_Blink_Strike_and_Dumned_Skull_and_Weakness_of_Emptiness_and_Search_Victim_BH_Func002Func004Func002002001003 returns boolean
    return GetBooleanAnd(IsUnitAliveBJ(GetFilterUnit()), GetBooleanAnd(IsUnitType(GetFilterUnit(), UNIT_TYPE_MAGIC_IMMUNE) == false != null, IsPlayerEnemy(GetOwningPlayer(GetFilterUnit()), GetOwningPlayer(GetEnumUnit()))))
endfunction

function Trig_Use_Blink_Strike_and_Dumned_Skull_and_Weakness_of_Emptiness_and_Search_Victim_BH_Func002Func005Func001002001003 returns boolean
    return GetBooleanAnd(GetBooleanAnd(IsUnitAliveBJ(GetFilterUnit()), IsUnitType(GetFilterUnit(), UNIT_TYPE_HERO) != null), GetBooleanAnd(IsUnitType(GetFilterUnit(), UNIT_TYPE_MAGIC_IMMUNE) == false != null, IsPlayerEnemy(GetOwningPlayer(GetFilterUnit()), GetOwningPlayer(GetEnumUnit()))))
endfunction

function Trig_Use_Blink_Strike_and_Dumned_Skull_and_Weakness_of_Emptiness_and_Search_Victim_BH_Func002A
    if GetUnitAbilityLevelSwapped('A09P', GetEnumUnit()) > 0 then
        udg_Temp_Unit = GroupPickRandomUnit(GetUnitsInRangeOfLocMatching(700., GetUnitLoc(GetEnumUnit()), Condition(function Trig_Use_Blink_Strike_and_Dumned_Skull_and_Weakness_of_Emptiness_and_Search_Victim_BH_Func002Func001Func001002001003)))
        if udg_Temp_Unit != null then
            IssueTargetOrderById(GetEnumUnit(), $D0258, udg_Temp_Unit)
        endif
    endif
    if GetUnitAbilityLevelSwapped('A0H0', GetEnumUnit()) > 0 and GetRandomInt(1, 3) == 4 then
        udg_Temp_Unit = GroupPickRandomUnit(GetUnitsInRangeOfLocMatching(800., GetUnitLoc(GetEnumUnit()), Condition(function Trig_Use_Blink_Strike_and_Dumned_Skull_and_Weakness_of_Emptiness_and_Search_Victim_BH_Func002Func002Func001002001003)))
        IssueTargetOrderById(GetEnumUnit(), $D027C, udg_Temp_Unit)
    endif
    if GetUnitAbilityLevelSwapped('A0H1', GetEnumUnit()) > 0 and GetRandomInt(1, 3) == 4 then
        udg_Temp_Unit = GroupPickRandomUnit(GetUnitsInRangeOfLocMatching(1000., GetUnitLoc(GetEnumUnit()), Condition(function Trig_Use_Blink_Strike_and_Dumned_Skull_and_Weakness_of_Emptiness_and_Search_Victim_BH_Func002Func003Func001002001003)))
        IssueTargetOrderById(GetEnumUnit(), $D000C, udg_Temp_Unit)
    endif
    if GetUnitAbilityLevelSwapped('A0HC', GetEnumUnit()) > 0 and GetRandomInt(1, 2) == 1 then
        udg_Temp_Unit = null
        udg_Temp_Unit = GroupPickRandomUnit(GetUnitsInRangeOfLocMatching(650., GetUnitLoc(GetEnumUnit()), Condition(function Trig_Use_Blink_Strike_and_Dumned_Skull_and_Weakness_of_Emptiness_and_Search_Victim_BH_Func002Func004Func002002001003)))
        if udg_Temp_Unit != null then
            IssueImmediateOrderById(GetEnumUnit(), $D00F3)
        endif
    endif
    if GetUnitAbilityLevelSwapped('A0HA', GetEnumUnit()) > 0 then
        udg_Temp_Unit = GroupPickRandomUnit(GetUnitsInRangeOfLocMatching(1000., GetUnitLoc(GetEnumUnit()), Condition(function Trig_Use_Blink_Strike_and_Dumned_Skull_and_Weakness_of_Emptiness_and_Search_Victim_BH_Func002Func005Func001002001003)))
        if udg_Temp_Unit != null then
            IssueTargetOrderById(GetEnumUnit(), $D00E4, udg_Temp_Unit)
        endif
    endif
endfunction

function Trig_Use_Blink_Strike_and_Dumned_Skull_and_Weakness_of_Emptiness_and_Search_Victim_BH_Actions
    ForGroupBJ(GetUnitsInRectMatching(bj_mapInitialPlayableArea, Condition(function Trig_Use_Blink_Strike_and_Dumned_Skull_and_Weakness_of_Emptiness_and_Search_Victim_BH_Func002001002)), function Trig_Use_Blink_Strike_and_Dumned_Skull_and_Weakness_of_Emptiness_and_Search_Victim_BH_Func002A)
endfunction

function InitTrig_Use_Blink_Strike_and_Dumned_Skull_and_Weakness_of_Emptiness_and_Search_Victim_BH
    gg_trg_Use_Blink_Strike_and_Dumned_Skull_and_Weakness_of_Emptiness_and_Search_Victim_BH = CreateTrigger()
    TriggerRegisterTimerEventPeriodic(gg_trg_Use_Blink_Strike_and_Dumned_Skull_and_Weakness_of_Emptiness_and_Search_Victim_BH, 1.)
    TriggerAddCondition(gg_trg_Use_Blink_Strike_and_Dumned_Skull_and_Weakness_of_Emptiness_and_Search_Victim_BH, Condition(function Trig_Use_Blink_Strike_and_Dumned_Skull_and_Weakness_of_Emptiness_and_Search_Victim_BH_Conditions))
    TriggerAddAction(gg_trg_Use_Blink_Strike_and_Dumned_Skull_and_Weakness_of_Emptiness_and_Search_Victim_BH, function Trig_Use_Blink_Strike_and_Dumned_Skull_and_Weakness_of_Emptiness_and_Search_Victim_BH_Actions)
endfunction
