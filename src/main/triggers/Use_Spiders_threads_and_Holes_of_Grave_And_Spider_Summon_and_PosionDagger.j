trigger gg_trg_Use_Spiders_threads_and_Holes_of_Grave_And_Spider_Summon_and_PosionDagger = null

function Trig_Use_Spiders_threads_and_Holes_of_Grave_And_Spider_Summon_and_PosionDagger_Loop_Is_Enemy_Condition returns boolean
    return (GetUnitState(GetFilterUnit(), UNIT_STATE_LIFE) > .405 and IsUnitType(GetFilterUnit(), UNIT_TYPE_MAGIC_IMMUNE) == false and IsPlayerEnemy(udg_Temp_Player[1], GetOwningPlayer(GetFilterUnit()))) != null
endfunction

function Trig_Use_Spiders_threads_and_Holes_of_Grave_And_Spider_Summon_and_PosionDagger_Loop_Is_Ally_Condition returns boolean
    return (GetUnitState(GetFilterUnit(), UNIT_STATE_LIFE) > .405 and IsUnitType(GetFilterUnit(), UNIT_TYPE_MAGIC_IMMUNE) == false and IsPlayerAlly(udg_Temp_Player[1], GetOwningPlayer(GetFilterUnit()))) != null
endfunction

function Trig_Use_Spiders_threads_and_Holes_of_Grave_And_Spider_Summon_and_PosionDagger_All_Condition returns boolean
    return IsPlayerInForce(GetOwningPlayer(GetFilterUnit()), udg_Players_Enemy_Group)
endfunction

function Trig_Use_Spiders_threads_and_Holes_of_Grave_And_Spider_Summon_and_PosionDagger_Actions
    group gall = CreateGroup()
    group g
    group g2
    unit Picked
    unit target
    real x
    real y
    GroupEnumUnitsInRect(gall, bj_mapInitialPlayableArea, Condition(function Trig_Use_Spiders_threads_and_Holes_of_Grave_And_Spider_Summon_and_PosionDagger_All_Condition))
    g = CreateGroup()
    GroupToGroup(gall, g)
    loop
        Picked = FirstOfGroup(g)
        exitwhen Picked == null
        if GetUnitAbilityLevel(Picked, 'A0DY') > 0 and GetRandomInt(1, 2) == 1 then
            g2 = CreateGroup()
            x = GetUnitX(Picked)
            y = GetUnitY(Picked)
            udg_Temp_Player[1] = GetOwningPlayer(Picked)
            GroupEnumUnitsInRange(g2, x, y, 600., Condition(function Trig_Use_Spiders_threads_and_Holes_of_Grave_And_Spider_Summon_and_PosionDagger_Loop_Is_Ally_Condition))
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
        if GetUnitAbilityLevel(Picked, 'A0E2') > 0 and GetRandomInt(1, 2) == 1 then
            g2 = CreateGroup()
            x = GetUnitX(Picked)
            y = GetUnitY(Picked)
            udg_Temp_Player[1] = GetOwningPlayer(Picked)
            GroupEnumUnitsInRange(g2, x, y, 700., Condition(function Trig_Use_Spiders_threads_and_Holes_of_Grave_And_Spider_Summon_and_PosionDagger_Loop_Is_Enemy_Condition))
            RandomUnitFromGroup(1, g2)
            g2 = CreateGroup()
            GroupToGroup(udg_GroupRandomUnitFromGroup, g2)
            target = FirstOfGroup(g2)
            if target != null then
                IssuePointOrderById(Picked, $D009D, GetUnitX(target), GetUnitY(target))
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
        if GetUnitAbilityLevel(Picked, 'A08U') > 0 and GetRandomInt(1, 2) == 1 then
            g2 = CreateGroup()
            x = GetUnitX(Picked)
            y = GetUnitY(Picked)
            udg_Temp_Player[1] = GetOwningPlayer(Picked)
            GroupEnumUnitsInRange(g2, x, y, 900., Condition(function Trig_Use_Spiders_threads_and_Holes_of_Grave_And_Spider_Summon_and_PosionDagger_Loop_Is_Enemy_Condition))
            RandomUnitFromGroup(1, g2)
            g2 = CreateGroup()
            GroupToGroup(udg_GroupRandomUnitFromGroup, g2)
            target = FirstOfGroup(g2)
            if target != null then
                IssuePointOrderById(Picked, $D0278, GetUnitX(target), GetUnitY(target))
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
        if GetUnitAbilityLevel(Picked, 'A082') > 0 and GetRandomInt(1, 2) == 1 then
            g2 = CreateGroup()
            x = GetUnitX(Picked)
            y = GetUnitY(Picked)
            udg_Temp_Player[1] = GetOwningPlayer(Picked)
            GroupEnumUnitsInRange(g2, x, y, 250., Condition(function Trig_Use_Spiders_threads_and_Holes_of_Grave_And_Spider_Summon_and_PosionDagger_Loop_Is_Enemy_Condition))
            RandomUnitFromGroup(1, g2)
            g2 = CreateGroup()
            GroupToGroup(udg_GroupRandomUnitFromGroup, g2)
            target = FirstOfGroup(g2)
            if target != null then
                IssueTargetOrderById(Picked, $D022F, target)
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
        if GetUnitAbilityLevel(Picked, 'A08Q') > 0 and GetRandomInt(1, 2) == 1 then
            g2 = CreateGroup()
            x = GetUnitX(Picked)
            y = GetUnitY(Picked)
            udg_Temp_Player[1] = GetOwningPlayer(Picked)
            GroupEnumUnitsInRange(g2, x, y, 500., Condition(function Trig_Use_Spiders_threads_and_Holes_of_Grave_And_Spider_Summon_and_PosionDagger_Loop_Is_Enemy_Condition))
            RandomUnitFromGroup(1, g2)
            g2 = CreateGroup()
            GroupToGroup(udg_GroupRandomUnitFromGroup, g2)
            target = FirstOfGroup(g2)
            if target != null then
                IssueTargetOrderById(Picked, $D00F3, target)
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
        if GetUnitAbilityLevel(Picked, 'A08T') > 0 and GetRandomInt(1, 2) == 1 then
            g2 = CreateGroup()
            x = GetUnitX(Picked)
            y = GetUnitY(Picked)
            udg_Temp_Player[1] = GetOwningPlayer(Picked)
            GroupEnumUnitsInRange(g2, x, y, 650., Condition(function Trig_Use_Spiders_threads_and_Holes_of_Grave_And_Spider_Summon_and_PosionDagger_Loop_Is_Enemy_Condition))
            RandomUnitFromGroup(1, g2)
            g2 = CreateGroup()
            GroupToGroup(udg_GroupRandomUnitFromGroup, g2)
            target = FirstOfGroup(g2)
            if target != null then
                IssueTargetOrderById(Picked, $D02B6, target)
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

function Trig_Use_Spiders_threads_and_Holes_of_Grave_And_Spider_Summon_and_PosionDagger_Conditions returns boolean
    return udg_Nomer_samoi_volni == 4
endfunction

function InitTrig_Use_Spiders_threads_and_Holes_of_Grave_And_Spider_Summon_and_PosionDagger
    gg_trg_Use_Spiders_threads_and_Holes_of_Grave_And_Spider_Summon_and_PosionDagger = CreateTrigger()
    TriggerRegisterTimerEvent(gg_trg_Use_Spiders_threads_and_Holes_of_Grave_And_Spider_Summon_and_PosionDagger, 1., true)
    TriggerAddCondition(gg_trg_Use_Spiders_threads_and_Holes_of_Grave_And_Spider_Summon_and_PosionDagger, Condition(function Trig_Use_Spiders_threads_and_Holes_of_Grave_And_Spider_Summon_and_PosionDagger_Conditions))
    TriggerAddAction(gg_trg_Use_Spiders_threads_and_Holes_of_Grave_And_Spider_Summon_and_PosionDagger, function Trig_Use_Spiders_threads_and_Holes_of_Grave_And_Spider_Summon_and_PosionDagger_Actions)
endfunction
