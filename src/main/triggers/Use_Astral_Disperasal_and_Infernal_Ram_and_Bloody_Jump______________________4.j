trigger gg_trg_Use_Astral_Disperasal_and_Infernal_Ram_and_Bloody_Jump______________________4 = null

function Trig_Use_Astral_Disperasal_and_Infernal_Ram_and_Bloody_Jump______________________4_Conditions returns boolean
    return udg_Nomer_samoi_volni == 9
endfunction

function Trig_Use_Astral_Disperasal_and_Infernal_Ram_and_Bloody_Jump______________________4_Func002001002 returns boolean
    return IsPlayerInForce(GetOwningPlayer(GetFilterUnit()), udg_Players_Enemy_Group)
endfunction

function Trig_Use_Astral_Disperasal_and_Infernal_Ram_and_Bloody_Jump______________________4_Func002Func001Func001002001003 returns boolean
    return GetBooleanAnd(IsUnitAliveBJ(GetFilterUnit()), GetBooleanAnd(IsUnitType(GetFilterUnit(), UNIT_TYPE_MAGIC_IMMUNE) == false != null, IsPlayerEnemy(GetOwningPlayer(GetFilterUnit()), GetOwningPlayer(GetEnumUnit()))))
endfunction

function Trig_Use_Astral_Disperasal_and_Infernal_Ram_and_Bloody_Jump______________________4_Func002Func002Func001002001003 returns boolean
    return GetBooleanAnd(GetBooleanAnd(IsUnitAliveBJ(GetFilterUnit()), IsUnitType(GetFilterUnit(), UNIT_TYPE_STRUCTURE) == false != null), GetBooleanAnd(IsUnitType(GetFilterUnit(), UNIT_TYPE_MAGIC_IMMUNE) == false != null, IsPlayerEnemy(GetOwningPlayer(GetFilterUnit()), GetOwningPlayer(GetEnumUnit()))))
endfunction

function Trig_Use_Astral_Disperasal_and_Infernal_Ram_and_Bloody_Jump______________________4_Func002Func003Func001002001003 returns boolean
    return GetBooleanAnd(GetBooleanAnd(IsUnitAliveBJ(GetFilterUnit()), IsUnitType(GetFilterUnit(), UNIT_TYPE_STRUCTURE) == false != null), GetBooleanAnd(IsUnitType(GetFilterUnit(), UNIT_TYPE_MAGIC_IMMUNE) == false != null, IsPlayerEnemy(GetOwningPlayer(GetFilterUnit()), GetOwningPlayer(GetEnumUnit()))))
endfunction

function Trig_Use_Astral_Disperasal_and_Infernal_Ram_and_Bloody_Jump______________________4_Func002A
    if GetUnitAbilityLevelSwapped('A0GF', GetEnumUnit()) > 0 and GetRandomInt(1, 1) == 1 then
        udg_Temp_Unit = GroupPickRandomUnit(GetUnitsInRangeOfLocMatching(1200., GetUnitLoc(GetEnumUnit()), Condition(function Trig_Use_Astral_Disperasal_and_Infernal_Ram_and_Bloody_Jump______________________4_Func002Func001Func001002001003)))
        if udg_Temp_Unit != null then
            IssueTargetOrderById(GetEnumUnit(), $D0296, udg_Temp_Unit)
        endif
    endif
    if GetUnitAbilityLevelSwapped('A0GM', GetEnumUnit()) > 0 and GetRandomInt(1, 1) == 1 then
        udg_Temp_Unit = GroupPickRandomUnit(GetUnitsInRangeOfLocMatching(1000., GetUnitLoc(GetEnumUnit()), Condition(function Trig_Use_Astral_Disperasal_and_Infernal_Ram_and_Bloody_Jump______________________4_Func002Func002Func001002001003)))
        if udg_Temp_Unit != null then
            IssueTargetOrderById(GetEnumUnit(), $D010E, udg_Temp_Unit)
        endif
    endif
    if GetUnitAbilityLevelSwapped('A0GI', GetEnumUnit()) > 0 and GetRandomInt(1, 1) == 1 then
        udg_Temp_Unit = GroupPickRandomUnit(GetUnitsInRangeOfLocMatching(1200., GetUnitLoc(GetEnumUnit()), Condition(function Trig_Use_Astral_Disperasal_and_Infernal_Ram_and_Bloody_Jump______________________4_Func002Func003Func001002001003)))
        if udg_Temp_Unit != null then
            IssueTargetOrderById(GetEnumUnit(), $D007D, udg_Temp_Unit)
        endif
    endif
endfunction

function Trig_Use_Astral_Disperasal_and_Infernal_Ram_and_Bloody_Jump______________________4_Actions
    ForGroupBJ(GetUnitsInRectMatching(bj_mapInitialPlayableArea, Condition(function Trig_Use_Astral_Disperasal_and_Infernal_Ram_and_Bloody_Jump______________________4_Func002001002)), function Trig_Use_Astral_Disperasal_and_Infernal_Ram_and_Bloody_Jump______________________4_Func002A)
endfunction

function InitTrig_Use_Astral_Disperasal_and_Infernal_Ram_and_Bloody_Jump______________________4
    gg_trg_Use_Astral_Disperasal_and_Infernal_Ram_and_Bloody_Jump______________________4 = CreateTrigger()
    TriggerRegisterTimerEventPeriodic(gg_trg_Use_Astral_Disperasal_and_Infernal_Ram_and_Bloody_Jump______________________4, 1.)
    TriggerAddCondition(gg_trg_Use_Astral_Disperasal_and_Infernal_Ram_and_Bloody_Jump______________________4, Condition(function Trig_Use_Astral_Disperasal_and_Infernal_Ram_and_Bloody_Jump______________________4_Conditions))
    TriggerAddAction(gg_trg_Use_Astral_Disperasal_and_Infernal_Ram_and_Bloody_Jump______________________4, function Trig_Use_Astral_Disperasal_and_Infernal_Ram_and_Bloody_Jump______________________4_Actions)
endfunction
