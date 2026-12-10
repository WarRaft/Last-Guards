trigger gg_trg_UseBeornSpells = null

function Trig_UseBeornSpells_Is_Enemy_Condition returns boolean
    return (GetUnitState(GetFilterUnit(), UNIT_STATE_LIFE) > .405 and IsUnitType(GetFilterUnit(), UNIT_TYPE_MAGIC_IMMUNE) == false and IsPlayerEnemy(udg_Temp_Player[1], GetOwningPlayer(GetFilterUnit()))) != null
endfunction

function Trig_UseBeornSpells_Is_Ally_Condition returns boolean
    return (GetUnitState(GetFilterUnit(), UNIT_STATE_LIFE) > .405 and GetUnitState(GetFilterUnit(), UNIT_STATE_LIFE) < GetUnitState(GetFilterUnit(), UNIT_STATE_MAX_LIFE) * .6 and IsUnitType(GetFilterUnit(), UNIT_TYPE_MAGIC_IMMUNE) == false and IsPlayerAlly(udg_Temp_Player[1], GetOwningPlayer(GetFilterUnit()))) != null
endfunction

function Trig_UseBeornSpells_Condition returns boolean
    return IsPlayerInForce(GetOwningPlayer(GetFilterUnit()), udg_Players_Enemy_Group)
endfunction

function Trig_UseBeornSpells_Actions
    group gall = CreateGroup()
    group g
    group g2
    unit Picked
    unit target
    real x
    real y
    GroupEnumUnitsInRect(gall, bj_mapInitialPlayableArea, Condition(function Trig_UseBeornSpells_Condition))
    g = CreateGroup()
    GroupToGroup(gall, g)
    loop
        Picked = FirstOfGroup(g)
        exitwhen Picked == null
        if GetUnitAbilityLevel(Picked, 'A0OD') > 0 and GetRandomInt(1, 2) == 1 then
            g2 = CreateGroup()
            x = GetUnitX(Picked)
            y = GetUnitY(Picked)
            udg_Temp_Player[1] = GetOwningPlayer(Picked)
            GroupEnumUnitsInRange(g2, x, y, 600., Condition(function Trig_UseBeornSpells_Is_Enemy_Condition))
            RandomUnitFromGroup(1, g2)
            g2 = CreateGroup()
            GroupToGroup(udg_GroupRandomUnitFromGroup, g2)
            target = FirstOfGroup(g2)
            if target != null then
                IssueTargetOrderById(Picked, $D00CB, target)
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
        if GetUnitAbilityLevel(Picked, 'A0OC') > 0 and GetRandomInt(1, 2) == 1 then
            g2 = CreateGroup()
            x = GetUnitX(Picked)
            y = GetUnitY(Picked)
            udg_Temp_Player[1] = GetOwningPlayer(Picked)
            GroupEnumUnitsInRange(g2, x, y, 575., Condition(function Trig_UseBeornSpells_Is_Ally_Condition))
            RandomUnitFromGroup(1, g2)
            g2 = CreateGroup()
            GroupToGroup(udg_GroupRandomUnitFromGroup, g2)
            target = FirstOfGroup(g2)
            if target != null then
                IssueTargetOrderById(Picked, $D00C0, target)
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
        if GetUnitAbilityLevel(Picked, 'A0OF') > 0 and GetRandomInt(1, 3) <= 2 then
            g2 = CreateGroup()
            x = GetUnitX(Picked)
            y = GetUnitY(Picked)
            udg_Temp_Player[1] = GetOwningPlayer(Picked)
            GroupEnumUnitsInRange(g2, x, y, 300., Condition(function Trig_UseBeornSpells_Is_Enemy_Condition))
            RandomUnitFromGroup(1, g2)
            g2 = CreateGroup()
            GroupToGroup(udg_GroupRandomUnitFromGroup, g2)
            target = FirstOfGroup(g2)
            if target != null then
                IssueTargetOrderById(Picked, $D00BD, target)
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

function InitTrig_UseBeornSpells
    gg_trg_UseBeornSpells = CreateTrigger()
    TriggerRegisterTimerEvent(gg_trg_UseBeornSpells, 1., true)
    TriggerAddAction(gg_trg_UseBeornSpells, function Trig_UseBeornSpells_Actions)
endfunction
