trigger gg_trg_Use_RootSystem_and_Rejuvination_and_Powerlessness_and_RageOfDecay = null

function Trig_Use_RootSystem_and_Rejuvination_and_Powerlessness_and_RageOfDecay_Conditions returns boolean
    return udg_Nomer_samoi_volni == 5
endfunction

function Trig_Use_RootSystem_and_Rejuvination_and_Powerlessness_and_RageOfDecay_Func003001002 returns boolean
    return IsPlayerInForce(GetOwningPlayer(GetFilterUnit()), udg_Players_Enemy_Group)
endfunction

function Trig_Use_RootSystem_and_Rejuvination_and_Powerlessness_and_RageOfDecay_Func003Func001Func001002001003 returns boolean
    return GetBooleanAnd(IsUnitAliveBJ(GetFilterUnit()), GetBooleanAnd(IsUnitType(GetFilterUnit(), UNIT_TYPE_MAGIC_IMMUNE) == false != null, IsPlayerAlly(GetOwningPlayer(GetFilterUnit()), GetOwningPlayer(GetEnumUnit()))))
endfunction

function Trig_Use_RootSystem_and_Rejuvination_and_Powerlessness_and_RageOfDecay_Func003Func002Func001002001003 returns boolean
    return GetBooleanAnd(IsUnitAliveBJ(GetFilterUnit()), GetBooleanAnd(GetBooleanAnd(IsUnitType(GetFilterUnit(), UNIT_TYPE_MAGIC_IMMUNE) == false != null, GetUnitStateSwap(UNIT_STATE_LIFE, GetFilterUnit()) < GetUnitStateSwap(UNIT_STATE_MAX_LIFE, GetFilterUnit()) * .6), IsPlayerAlly(GetOwningPlayer(GetFilterUnit()), GetOwningPlayer(GetEnumUnit()))))
endfunction

function Trig_Use_RootSystem_and_Rejuvination_and_Powerlessness_and_RageOfDecay_Func003Func003Func001002001003 returns boolean
    return GetBooleanAnd(IsUnitAliveBJ(GetFilterUnit()), GetBooleanAnd(IsUnitType(GetFilterUnit(), UNIT_TYPE_MAGIC_IMMUNE) == false != null, IsPlayerEnemy(GetOwningPlayer(GetFilterUnit()), GetOwningPlayer(GetEnumUnit()))))
endfunction

function Trig_Use_RootSystem_and_Rejuvination_and_Powerlessness_and_RageOfDecay_Func003Func004Func001002001003 returns boolean
    return GetBooleanAnd(IsUnitAliveBJ(GetFilterUnit()), GetBooleanAnd(IsUnitType(GetFilterUnit(), UNIT_TYPE_MAGIC_IMMUNE) == false != null, IsPlayerEnemy(GetOwningPlayer(GetFilterUnit()), GetOwningPlayer(GetEnumUnit()))))
endfunction

function Trig_Use_RootSystem_and_Rejuvination_and_Powerlessness_and_RageOfDecay_Func003A
    if GetUnitAbilityLevelSwapped('A090', GetEnumUnit()) > 0 and GetRandomInt(1, 2) == 3 then
        udg_Temp_Unit = GroupPickRandomUnit(GetUnitsInRangeOfLocMatching(700., GetUnitLoc(GetEnumUnit()), Condition(function Trig_Use_RootSystem_and_Rejuvination_and_Powerlessness_and_RageOfDecay_Func003Func001Func001002001003)))
        if udg_Temp_Unit != null then
            IssueTargetOrderById(GetEnumUnit(), $D0213, udg_Temp_Unit)
        endif
    endif
    if GetUnitAbilityLevelSwapped('A08Y', GetEnumUnit()) > 0 and GetRandomInt(1, 2) == 1 then
        udg_Temp_Unit = GroupPickRandomUnit(GetUnitsInRangeOfLocMatching(800., GetUnitLoc(GetEnumUnit()), Condition(function Trig_Use_RootSystem_and_Rejuvination_and_Powerlessness_and_RageOfDecay_Func003Func002Func001002001003)))
        if udg_Temp_Unit != null then
            IssueTargetOrderById(GetEnumUnit(), $D00C0, udg_Temp_Unit)
        endif
    endif
    if GetUnitAbilityLevelSwapped('S000', GetEnumUnit()) > 0 and GetRandomInt(1, 2) == 1 then
        udg_Temp_Unit = GroupPickRandomUnit(GetUnitsInRangeOfLocMatching(225., GetUnitLoc(GetEnumUnit()), Condition(function Trig_Use_RootSystem_and_Rejuvination_and_Powerlessness_and_RageOfDecay_Func003Func003Func001002001003)))
        if udg_Temp_Unit != null then
            IssueTargetOrderById(GetEnumUnit(), $D00DD, udg_Temp_Unit)
        endif
    endif
    if GetUnitAbilityLevelSwapped('A091', GetEnumUnit()) > 0 and GetRandomInt(1, 2) == 1 then
        udg_Temp_Unit = GroupPickRandomUnit(GetUnitsInRangeOfLocMatching(600., GetUnitLoc(GetEnumUnit()), Condition(function Trig_Use_RootSystem_and_Rejuvination_and_Powerlessness_and_RageOfDecay_Func003Func004Func001002001003)))
        if udg_Temp_Unit != null then
            IssueImmediateOrderById(GetEnumUnit(), $D0278)
        endif
    endif
endfunction

function Trig_Use_RootSystem_and_Rejuvination_and_Powerlessness_and_RageOfDecay_Actions
    ForGroupBJ(GetUnitsInRectMatching(bj_mapInitialPlayableArea, Condition(function Trig_Use_RootSystem_and_Rejuvination_and_Powerlessness_and_RageOfDecay_Func003001002)), function Trig_Use_RootSystem_and_Rejuvination_and_Powerlessness_and_RageOfDecay_Func003A)
endfunction

function InitTrig_Use_RootSystem_and_Rejuvination_and_Powerlessness_and_RageOfDecay
    gg_trg_Use_RootSystem_and_Rejuvination_and_Powerlessness_and_RageOfDecay = CreateTrigger()
    TriggerRegisterTimerEventPeriodic(gg_trg_Use_RootSystem_and_Rejuvination_and_Powerlessness_and_RageOfDecay, 1.)
    TriggerAddCondition(gg_trg_Use_RootSystem_and_Rejuvination_and_Powerlessness_and_RageOfDecay, Condition(function Trig_Use_RootSystem_and_Rejuvination_and_Powerlessness_and_RageOfDecay_Conditions))
    TriggerAddAction(gg_trg_Use_RootSystem_and_Rejuvination_and_Powerlessness_and_RageOfDecay, function Trig_Use_RootSystem_and_Rejuvination_and_Powerlessness_and_RageOfDecay_Actions)
endfunction
