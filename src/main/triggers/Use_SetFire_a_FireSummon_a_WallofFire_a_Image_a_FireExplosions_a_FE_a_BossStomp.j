trigger gg_trg_Use_SetFire_a_FireSummon_a_WallofFire_a_Image_a_FireExplosions_a_FE_a_BossStomp = null

function Trig_Use_SetFire_a_FireSummon_a_WallofFire_a_Image_a_FireExplosions_a_FE_a_BossStomp_Conditions returns boolean
    return udg_Nomer_samoi_volni == $A
endfunction

function Trig_Use_SetFire_a_FireSummon_a_WallofFire_a_Image_a_FireExplosions_a_FE_a_BossStomp_Func002001002 returns boolean
    return IsPlayerInForce(GetOwningPlayer(GetFilterUnit()), udg_Players_Enemy_Group)
endfunction

function Trig_Use_SetFire_a_FireSummon_a_WallofFire_a_Image_a_FireExplosions_a_FE_a_BossStomp_Func002Func001Func001002001003 returns boolean
    return GetBooleanAnd(IsUnitAliveBJ(GetFilterUnit()), GetBooleanAnd(IsUnitType(GetFilterUnit(), UNIT_TYPE_MAGIC_IMMUNE) == false != null, IsPlayerEnemy(GetOwningPlayer(GetFilterUnit()), GetOwningPlayer(GetEnumUnit()))))
endfunction

function Trig_Use_SetFire_a_FireSummon_a_WallofFire_a_Image_a_FireExplosions_a_FE_a_BossStomp_Func002Func002Func001002001003 returns boolean
    return GetBooleanAnd(IsUnitAliveBJ(GetFilterUnit()), GetBooleanAnd(IsUnitType(GetFilterUnit(), UNIT_TYPE_MAGIC_IMMUNE) == false != null, IsPlayerEnemy(GetOwningPlayer(GetFilterUnit()), GetOwningPlayer(GetEnumUnit()))))
endfunction

function Trig_Use_SetFire_a_FireSummon_a_WallofFire_a_Image_a_FireExplosions_a_FE_a_BossStomp_Func002Func003Func003002001003 returns boolean
    return GetBooleanAnd(IsUnitAliveBJ(GetFilterUnit()), GetBooleanAnd(GetUnitTypeId(GetFilterUnit()) == 'n01D', IsPlayerAlly(GetOwningPlayer(GetFilterUnit()), GetOwningPlayer(GetEnumUnit()))))
endfunction

function Trig_Use_SetFire_a_FireSummon_a_WallofFire_a_Image_a_FireExplosions_a_FE_a_BossStomp_Func002Func004Func003002001003 returns boolean
    return GetBooleanAnd(IsUnitAliveBJ(GetFilterUnit()), IsPlayerAlly(GetOwningPlayer(GetFilterUnit()), GetOwningPlayer(GetEnumUnit())))
endfunction

function Trig_Use_SetFire_a_FireSummon_a_WallofFire_a_Image_a_FireExplosions_a_FE_a_BossStomp_Func002Func005Func001002001003 returns boolean
    return GetBooleanAnd(IsUnitAliveBJ(GetFilterUnit()), GetBooleanAnd(IsUnitType(GetFilterUnit(), UNIT_TYPE_MAGIC_IMMUNE) == false != null, IsPlayerEnemy(GetOwningPlayer(GetFilterUnit()), GetOwningPlayer(GetEnumUnit()))))
endfunction

function Trig_Use_SetFire_a_FireSummon_a_WallofFire_a_Image_a_FireExplosions_a_FE_a_BossStomp_Func002Func006Func001002001003 returns boolean
    return GetBooleanAnd(IsUnitAliveBJ(GetFilterUnit()), GetBooleanAnd(IsUnitType(GetFilterUnit(), UNIT_TYPE_MAGIC_IMMUNE) == false != null, IsPlayerEnemy(GetOwningPlayer(GetFilterUnit()), GetOwningPlayer(GetEnumUnit()))))
endfunction

function Trig_Use_SetFire_a_FireSummon_a_WallofFire_a_Image_a_FireExplosions_a_FE_a_BossStomp_Func002Func007Func001002001003 returns boolean
    return GetBooleanAnd(IsUnitAliveBJ(GetFilterUnit()), GetBooleanAnd(IsUnitType(GetFilterUnit(), UNIT_TYPE_MAGIC_IMMUNE) == false != null, IsPlayerEnemy(GetOwningPlayer(GetFilterUnit()), GetOwningPlayer(GetEnumUnit()))))
endfunction

function Trig_Use_SetFire_a_FireSummon_a_WallofFire_a_Image_a_FireExplosions_a_FE_a_BossStomp_Func002A
    if GetUnitAbilityLevelSwapped('A0GZ', GetEnumUnit()) > 0 and GetRandomInt(1, 2) == 3 then
        udg_Temp_Unit = GroupPickRandomUnit(GetUnitsInRangeOfLocMatching(600., GetUnitLoc(GetEnumUnit()), Condition(function Trig_Use_SetFire_a_FireSummon_a_WallofFire_a_Image_a_FireExplosions_a_FE_a_BossStomp_Func002Func001Func001002001003)))
        IssueTargetOrderById(GetEnumUnit(), $D02B6, udg_Temp_Unit)
    endif
    if GetUnitAbilityLevelSwapped('A0HH', GetEnumUnit()) > 0 and GetRandomInt(1, 2) == 1 then
        udg_Temp_Unit = GroupPickRandomUnit(GetUnitsInRangeOfLocMatching(800., GetUnitLoc(GetEnumUnit()), Condition(function Trig_Use_SetFire_a_FireSummon_a_WallofFire_a_Image_a_FireExplosions_a_FE_a_BossStomp_Func002Func002Func001002001003)))
        if udg_Temp_Unit != null then
            IssueImmediateOrderById(GetEnumUnit(), $D0081)
        endif
    endif
    if GetUnitAbilityLevelSwapped('A0HG', GetEnumUnit()) > 0 and GetRandomInt(1, 2) == 1 then
        udg_Temp_Unit = GroupPickRandomUnit(GetUnitsInRangeOfLocMatching(700., GetUnitLoc(GetEnumUnit()), Condition(function Trig_Use_SetFire_a_FireSummon_a_WallofFire_a_Image_a_FireExplosions_a_FE_a_BossStomp_Func002Func003Func003002001003)))
        if udg_Temp_Unit != null then
            IssuePointOrderById(GetEnumUnit(), $D00FA, GetUnitX(udg_Temp_Unit), GetUnitY(udg_Temp_Unit))
        endif
    endif
    if GetUnitAbilityLevelSwapped('A0HJ', GetEnumUnit()) > 0 and GetRandomInt(1, 2) == 1 then
        udg_Temp_Unit = GroupPickRandomUnit(GetUnitsInRangeOfLocMatching(700., GetUnitLoc(GetEnumUnit()), Condition(function Trig_Use_SetFire_a_FireSummon_a_WallofFire_a_Image_a_FireExplosions_a_FE_a_BossStomp_Func002Func004Func003002001003)))
        if udg_Temp_Unit != null then
            IssueTargetOrderById(GetEnumUnit(), $D0062, udg_Temp_Unit)
        endif
    endif
    if GetUnitAbilityLevelSwapped('A0HO', GetEnumUnit()) > 0 and GetRandomInt(1, 2) == 3 then
        udg_Temp_Unit = GroupPickRandomUnit(GetUnitsInRangeOfLocMatching(900., GetUnitLoc(GetEnumUnit()), Condition(function Trig_Use_SetFire_a_FireSummon_a_WallofFire_a_Image_a_FireExplosions_a_FE_a_BossStomp_Func002Func005Func001002001003)))
        IssueTargetOrderById(GetEnumUnit(), $D0255, udg_Temp_Unit)
    endif
    if GetUnitAbilityLevelSwapped('A0HQ', GetEnumUnit()) > 0 and GetRandomInt(1, 2) == 1 then
        udg_Temp_Unit = GroupPickRandomUnit(GetUnitsInRangeOfLocMatching(900., GetUnitLoc(GetEnumUnit()), Condition(function Trig_Use_SetFire_a_FireSummon_a_WallofFire_a_Image_a_FireExplosions_a_FE_a_BossStomp_Func002Func006Func001002001003)))
        IssueTargetOrderById(GetEnumUnit(), $D0278, udg_Temp_Unit)
    endif
    if GetUnitAbilityLevelSwapped('A0HS', GetEnumUnit()) > 0 and GetRandomInt(1, 2) == 1 then
        udg_Temp_Unit = GroupPickRandomUnit(GetUnitsInRangeOfLocMatching(300., GetUnitLoc(GetEnumUnit()), Condition(function Trig_Use_SetFire_a_FireSummon_a_WallofFire_a_Image_a_FireExplosions_a_FE_a_BossStomp_Func002Func007Func001002001003)))
        if udg_Temp_Unit != null then
            IssueImmediateOrderById(GetEnumUnit(), $D0105)
        endif
    endif
endfunction

function Trig_Use_SetFire_a_FireSummon_a_WallofFire_a_Image_a_FireExplosions_a_FE_a_BossStomp_Actions
    ForGroupBJ(GetUnitsInRectMatching(bj_mapInitialPlayableArea, Condition(function Trig_Use_SetFire_a_FireSummon_a_WallofFire_a_Image_a_FireExplosions_a_FE_a_BossStomp_Func002001002)), function Trig_Use_SetFire_a_FireSummon_a_WallofFire_a_Image_a_FireExplosions_a_FE_a_BossStomp_Func002A)
endfunction

function InitTrig_Use_SetFire_a_FireSummon_a_WallofFire_a_Image_a_FireExplosions_a_FE_a_BossStomp
    gg_trg_Use_SetFire_a_FireSummon_a_WallofFire_a_Image_a_FireExplosions_a_FE_a_BossStomp = CreateTrigger()
    TriggerRegisterTimerEventPeriodic(gg_trg_Use_SetFire_a_FireSummon_a_WallofFire_a_Image_a_FireExplosions_a_FE_a_BossStomp, 1.)
    TriggerAddCondition(gg_trg_Use_SetFire_a_FireSummon_a_WallofFire_a_Image_a_FireExplosions_a_FE_a_BossStomp, Condition(function Trig_Use_SetFire_a_FireSummon_a_WallofFire_a_Image_a_FireExplosions_a_FE_a_BossStomp_Conditions))
    TriggerAddAction(gg_trg_Use_SetFire_a_FireSummon_a_WallofFire_a_Image_a_FireExplosions_a_FE_a_BossStomp, function Trig_Use_SetFire_a_FireSummon_a_WallofFire_a_Image_a_FireExplosions_a_FE_a_BossStomp_Actions)
endfunction
