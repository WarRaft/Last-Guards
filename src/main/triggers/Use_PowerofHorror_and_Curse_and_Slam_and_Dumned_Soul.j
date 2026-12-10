trigger gg_trg_Use_PowerofHorror_and_Curse_and_Slam_and_Dumned_Soul = null

function Trig_Use_PowerofHorror_and_Curse_and_Slam_Loop_Is_Enemy_Condition returns boolean
    return (GetUnitState(GetFilterUnit(), UNIT_STATE_LIFE) > .405 and IsUnitType(GetFilterUnit(), UNIT_TYPE_MAGIC_IMMUNE) == false and IsPlayerEnemy(udg_Temp_Player[1], GetOwningPlayer(GetFilterUnit()))) != null
endfunction

function Trig_Use_PowerofHorror_and_Curse_and_Slam_Loop_Is_Ally_Condition returns boolean
    return (GetUnitState(GetFilterUnit(), UNIT_STATE_LIFE) > .405 and IsUnitType(GetFilterUnit(), UNIT_TYPE_MAGIC_IMMUNE) == false and IsPlayerAlly(udg_Temp_Player[1], GetOwningPlayer(GetFilterUnit()))) != null
endfunction

function Trig_Use_PowerofHorror_and_Curse_and_Slam_All_Condition returns boolean
    return IsPlayerInForce(GetOwningPlayer(GetFilterUnit()), udg_Players_Enemy_Group)
endfunction

function Trig_Use_PowerofHorror_and_Curse_and_Slam_Actions
    group gall = CreateGroup()
    group g
    group g2
    unit Picked
    unit target
    real x
    real y
    real dist
    real angle
    GroupEnumUnitsInRect(gall, bj_mapInitialPlayableArea, Condition(function Trig_Use_PowerofHorror_and_Curse_and_Slam_All_Condition))
    g = CreateGroup()
    GroupToGroup(gall, g)
    loop
        Picked = FirstOfGroup(g)
        exitwhen Picked == null
        if GetUnitAbilityLevel(Picked, 'A07X') > 0 and GetRandomInt(1, 2) == 1 then
            g2 = CreateGroup()
            x = GetUnitX(Picked)
            y = GetUnitY(Picked)
            udg_Temp_Player[1] = GetOwningPlayer(Picked)
            GroupEnumUnitsInRange(g2, x, y, 600., Condition(function Trig_Use_PowerofHorror_and_Curse_and_Slam_Loop_Is_Enemy_Condition))
            RandomUnitFromGroup(1, g2)
            g2 = CreateGroup()
            GroupToGroup(udg_GroupRandomUnitFromGroup, g2)
            target = FirstOfGroup(g2)
            if target != null then
                IssueTargetOrderById(Picked, $D00DE, target)
            endif
            udg_Temp_Player[1] = null
            GroupClear(g2)
            DestroyGroup(g2)
            g2 = null
            target = null
        endif
        GroupRemoveUnit(g, Picked)
    endloop
    Picked = null
    GroupClear(g)
    DestroyGroup(g)
    g = CreateGroup()
    GroupToGroup(gall, g)
    loop
        Picked = FirstOfGroup(g)
        exitwhen Picked == null
        if GetUnitAbilityLevel(Picked, 'A08B') > 0 and GetRandomInt(1, 2) == 1 then
            g2 = CreateGroup()
            x = GetUnitX(Picked)
            y = GetUnitY(Picked)
            udg_Temp_Player[1] = GetOwningPlayer(Picked)
            GroupEnumUnitsInRange(g2, x, y, 575., Condition(function Trig_Use_PowerofHorror_and_Curse_and_Slam_Loop_Is_Ally_Condition))
            RandomUnitFromGroup(1, g2)
            g2 = CreateGroup()
            GroupToGroup(udg_GroupRandomUnitFromGroup, g2)
            target = FirstOfGroup(g2)
            if target != null then
                IssueTargetOrderById(Picked, $D0062, target)
            endif
            udg_Temp_Player[1] = null
            GroupClear(g2)
            DestroyGroup(g2)
            g2 = null
            target = null
        endif
        GroupRemoveUnit(g, Picked)
    endloop
    Picked = null
    GroupClear(g)
    DestroyGroup(g)
    g = CreateGroup()
    GroupToGroup(gall, g)
    loop
        Picked = FirstOfGroup(g)
        exitwhen Picked == null
        if GetUnitAbilityLevel(Picked, 'A08C') > 0 and GetRandomInt(1, 2) == 1 then
            g2 = CreateGroup()
            x = GetUnitX(Picked)
            y = GetUnitY(Picked)
            udg_Temp_Player[1] = GetOwningPlayer(Picked)
            GroupEnumUnitsInRange(g2, x, y, 600., Condition(function Trig_Use_PowerofHorror_and_Curse_and_Slam_Loop_Is_Enemy_Condition))
            RandomUnitFromGroup(1, g2)
            g2 = CreateGroup()
            GroupToGroup(udg_GroupRandomUnitFromGroup, g2)
            target = FirstOfGroup(g2)
            if target != null then
                IssueTargetOrderById(Picked, $D0062, target)
            endif
            udg_Temp_Player[1] = null
            GroupClear(g2)
            DestroyGroup(g2)
            g2 = null
            target = null
        endif
        GroupRemoveUnit(g, Picked)
    endloop
    Picked = null
    GroupClear(g)
    DestroyGroup(g)
    g = CreateGroup()
    GroupToGroup(gall, g)
    loop
        Picked = FirstOfGroup(g)
        exitwhen Picked == null
        if GetUnitAbilityLevel(Picked, 'A08F') > 0 and GetRandomInt(1, 2) == 1 then
            g2 = CreateGroup()
            x = GetUnitX(Picked)
            y = GetUnitY(Picked)
            udg_Temp_Player[1] = GetOwningPlayer(Picked)
            GroupEnumUnitsInRange(g2, x, y, 300., Condition(function Trig_Use_PowerofHorror_and_Curse_and_Slam_Loop_Is_Enemy_Condition))
            RandomUnitFromGroup(1, g2)
            g2 = CreateGroup()
            GroupToGroup(udg_GroupRandomUnitFromGroup, g2)
            target = FirstOfGroup(g2)
            if target != null then
                IssueImmediateOrderById(Picked, $D011D)
            endif
            udg_Temp_Player[1] = null
            GroupClear(g2)
            DestroyGroup(g2)
            g2 = null
            target = null
        endif
        GroupRemoveUnit(g, Picked)
    endloop
    Picked = null
    GroupClear(g)
    DestroyGroup(g)
    g = CreateGroup()
    GroupToGroup(gall, g)
    loop
        Picked = FirstOfGroup(g)
        exitwhen Picked == null
        if GetUnitAbilityLevel(Picked, 'A08S') > 0 and GetRandomInt(1, 2) == 1 then
            g2 = CreateGroup()
            x = GetUnitX(Picked)
            y = GetUnitY(Picked)
            udg_Temp_Player[1] = GetOwningPlayer(Picked)
            GroupEnumUnitsInRange(g2, x, y, 600., Condition(function Trig_Use_PowerofHorror_and_Curse_and_Slam_Loop_Is_Ally_Condition))
            RandomUnitFromGroup(1, g2)
            g2 = CreateGroup()
            GroupToGroup(udg_GroupRandomUnitFromGroup, g2)
            target = FirstOfGroup(g2)
            if target != null then
                IssueTargetOrderById(Picked, $D00F1, target)
            endif
            udg_Temp_Player[1] = null
            GroupClear(g2)
            DestroyGroup(g2)
            g2 = null
            target = null
        endif
        GroupRemoveUnit(g, Picked)
    endloop
    Picked = null
    GroupClear(g)
    DestroyGroup(g)
    if GetRandomInt(1, 40) == 1 and udg_Is_Fast_Wave_Start_On_Off == false then
        g2 = CreateGroup()
        GroupAddGroup(udg_Gruppa_HeroUnitov_Geroev, g2)
        loop
            Picked = FirstOfGroup(g2)
            exitwhen Picked == null
            target = CreateUnit(Player(9), 'h00E', GetUnitX(Picked), GetUnitY(Picked), 270.)
            dist = GetRandomReal(100., 125.)
            angle = GetRandomReal(.0, 360.)
            UnitAddAbility(target, 'A0O3')
            UnitApplyTimedLife(target, 'BTLF', 2.)
            IssuePointOrderById(target, $D00FA, GetUnitX(Picked) + dist * Cos(angle * bj_DEGTORAD), GetUnitY(Picked) + dist * Sin(angle * bj_DEGTORAD))
            target = null
            GroupRemoveUnit(g2, Picked)
        endloop
        GroupClear(g2)
        DestroyGroup(g2)
        g2 = null
        Picked = null
    endif
    g = CreateGroup()
    GroupToGroup(gall, g)
    loop
        Picked = FirstOfGroup(g)
        exitwhen Picked == null
        if GetUnitAbilityLevel(Picked, 'A0O9') > 0 and GetRandomInt(1, 2) == 1 then
            g2 = CreateGroup()
            x = GetUnitX(Picked)
            y = GetUnitY(Picked)
            udg_Temp_Player[1] = GetOwningPlayer(Picked)
            GroupEnumUnitsInRange(g2, x, y, 600., Condition(function Trig_Use_PowerofHorror_and_Curse_and_Slam_Loop_Is_Enemy_Condition))
            RandomUnitFromGroup(1, g2)
            g2 = CreateGroup()
            GroupToGroup(udg_GroupRandomUnitFromGroup, g2)
            target = FirstOfGroup(g2)
            if target != null then
                IssueTargetOrderById(Picked, $D00FA, target)
            endif
            udg_Temp_Player[1] = null
            GroupClear(g2)
            DestroyGroup(g2)
            g2 = null
            target = null
        endif
        GroupRemoveUnit(g, Picked)
    endloop
    Picked = null
    GroupClear(g)
    DestroyGroup(g)
    g = CreateGroup()
    GroupToGroup(gall, g)
    loop
        Picked = FirstOfGroup(g)
        exitwhen Picked == null
        if GetUnitAbilityLevel(Picked, 'A0PI') > 0 and GetRandomInt(1, 2) == 1 then
            g2 = CreateGroup()
            x = GetUnitX(Picked)
            y = GetUnitY(Picked)
            udg_Temp_Player[1] = GetOwningPlayer(Picked)
            GroupEnumUnitsInRange(g2, x, y, 700., Condition(function Trig_Use_PowerofHorror_and_Curse_and_Slam_Loop_Is_Enemy_Condition))
            RandomUnitFromGroup(1, g2)
            g2 = CreateGroup()
            GroupToGroup(udg_GroupRandomUnitFromGroup, g2)
            target = FirstOfGroup(g2)
            if target != null then
                IssueTargetOrderById(Picked, $D021B, target)
            endif
            udg_Temp_Player[1] = null
            GroupClear(g2)
            DestroyGroup(g2)
            g2 = null
            target = null
        endif
        GroupRemoveUnit(g, Picked)
    endloop
    Picked = null
    GroupClear(g)
    DestroyGroup(g)
    g = CreateGroup()
    GroupToGroup(gall, g)
    loop
        Picked = FirstOfGroup(g)
        exitwhen Picked == null
        if GetUnitAbilityLevel(Picked, 'A08F') > 0 and GetRandomInt(1, 2) == 1 then
            g2 = CreateGroup()
            x = GetUnitX(Picked)
            y = GetUnitY(Picked)
            udg_Temp_Player[1] = GetOwningPlayer(Picked)
            GroupEnumUnitsInRange(g2, x, y, 200., Condition(function Trig_Use_PowerofHorror_and_Curse_and_Slam_Loop_Is_Enemy_Condition))
            RandomUnitFromGroup(1, g2)
            g2 = CreateGroup()
            GroupToGroup(udg_GroupRandomUnitFromGroup, g2)
            target = FirstOfGroup(g2)
            if target != null then
                IssueImmediateOrderById(Picked, $D00FB)
            endif
            udg_Temp_Player[1] = null
            GroupClear(g2)
            DestroyGroup(g2)
            g2 = null
            target = null
        endif
        GroupRemoveUnit(g, Picked)
    endloop
    GroupClear(g)
    DestroyGroup(g)
    GroupClear(gall)
    DestroyGroup(gall)
endfunction

function Trig_Use_PowerofHorror_and_Curse_and_Slam_Conditions returns boolean
    return udg_Nomer_samoi_volni == 2
endfunction

function InitTrig_Use_PowerofHorror_and_Curse_and_Slam_and_Dumned_Soul
    gg_trg_Use_PowerofHorror_and_Curse_and_Slam_and_Dumned_Soul = CreateTrigger()
    TriggerRegisterTimerEvent(gg_trg_Use_PowerofHorror_and_Curse_and_Slam_and_Dumned_Soul, 1., true)
    TriggerAddCondition(gg_trg_Use_PowerofHorror_and_Curse_and_Slam_and_Dumned_Soul, Condition(function Trig_Use_PowerofHorror_and_Curse_and_Slam_Conditions))
    TriggerAddAction(gg_trg_Use_PowerofHorror_and_Curse_and_Slam_and_Dumned_Soul, function Trig_Use_PowerofHorror_and_Curse_and_Slam_Actions)
endfunction
