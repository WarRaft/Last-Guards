trigger gg_trg_Use_UnholyFrenzy_and_Fire_Arrow = null

function Trig_Use_UnholyFrenzy_and_Fire_Arrow_Loop_Is_Enemy_Condition returns boolean
    return (GetUnitState(GetFilterUnit(), UNIT_STATE_LIFE) > .405 and IsUnitType(GetFilterUnit(), UNIT_TYPE_MAGIC_IMMUNE) == false and IsPlayerEnemy(udg_Temp_Player[1], GetOwningPlayer(GetFilterUnit()))) != null
endfunction

function Trig_Use_UnholyFrenzy_and_Fire_Arrow_Loop_Is_Ally_Condition returns boolean
    return (GetUnitState(GetFilterUnit(), UNIT_STATE_LIFE) > .405 and IsUnitType(GetFilterUnit(), UNIT_TYPE_MAGIC_IMMUNE) == false and IsPlayerAlly(udg_Temp_Player[1], GetOwningPlayer(GetFilterUnit()))) != null
endfunction

function Trig_Use_UnholyFrenzy_and_Fire_Arrow_All_Condition returns boolean
    return IsPlayerInForce(GetOwningPlayer(GetFilterUnit()), udg_Players_Enemy_Group)
endfunction

function Trig_Use_UnholyFrenzy_and_Fire_Arrow_Actions
    group gall = CreateGroup()
    group g
    group g2
    unit Picked
    unit target
    real x
    real y
    GroupEnumUnitsInRect(gall, bj_mapInitialPlayableArea, Condition(function Trig_Use_UnholyFrenzy_and_Fire_Arrow_All_Condition))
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
            GroupEnumUnitsInRange(g2, x, y, 600., Condition(function Trig_Use_UnholyFrenzy_and_Fire_Arrow_Loop_Is_Ally_Condition))
            RandomUnitFromGroup(1, g2)
            g2 = CreateGroup()
            GroupToGroup(udg_GroupRandomUnitFromGroup, g2)
            target = FirstOfGroup(g2)
            if target != null then
                IssueTargetOrderById(Picked, $D0085, target)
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
        if GetUnitAbilityLevel(Picked, 'A0NF') > 0 and GetRandomInt(1, 2) == 1 then
            g2 = CreateGroup()
            x = GetUnitX(Picked)
            y = GetUnitY(Picked)
            udg_Temp_Player[1] = GetOwningPlayer(Picked)
            GroupEnumUnitsInRange(g2, x, y, 575., Condition(function Trig_Use_UnholyFrenzy_and_Fire_Arrow_Loop_Is_Enemy_Condition))
            RandomUnitFromGroup(1, g2)
            g2 = CreateGroup()
            GroupToGroup(udg_GroupRandomUnitFromGroup, g2)
            target = FirstOfGroup(g2)
            if target != null then
                IssueTargetOrderById(Picked, $D00C1, target)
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

function Trig_Use_UnholyFrenzy_and_Fire_Arrow_Conditions returns boolean
    return udg_Nomer_samoi_volni == 1
endfunction

function InitTrig_Use_UnholyFrenzy_and_Fire_Arrow
    gg_trg_Use_UnholyFrenzy_and_Fire_Arrow = CreateTrigger()
    TriggerRegisterTimerEvent(gg_trg_Use_UnholyFrenzy_and_Fire_Arrow, 1., true)
    TriggerAddCondition(gg_trg_Use_UnholyFrenzy_and_Fire_Arrow, Condition(function Trig_Use_UnholyFrenzy_and_Fire_Arrow_Conditions))
    TriggerAddAction(gg_trg_Use_UnholyFrenzy_and_Fire_Arrow, function Trig_Use_UnholyFrenzy_and_Fire_Arrow_Actions)
endfunction
