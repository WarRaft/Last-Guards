trigger gg_trg_GuardsExorcistDead = null

function Trig_GuardsExorcistDead_Removes_Buffs_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    group g = LoadGroupHandle(udg_hash, h, 1)
    unit Picked
    loop
        Picked = FirstOfGroup(g)
        exitwhen Picked == null
        DestroyEffect(LoadEffectHandle(udg_hash, GetHandleId(Picked), $83))
        SetUnitLifeAndManaRegeneration(Picked, "life", -70)
        GroupRemoveUnit(g, Picked)
    endloop
    GroupClear(g)
    DestroyGroup(g)
    FlushChildHashtable(udg_hash, h)
    DestroyTimer(t)
endfunction

function Trig_GuardsExorcistDead_2and5sec_wait_Actions
    integer lopa = 0
    loop
        exitwhen lopa > 8
        if GetLocalPlayer() == Player(lopa) then
            DisplayTimedTextToPlayer(GetLocalPlayer(), .0, .0, 99999., "|cff99ccffИгрa завершена. Всем игрокам огромное спасибо за участие!!!!|r")
            CreateFogModifierRadiusLocBJ(true, GetLocalPlayer(), FOG_OF_WAR_VISIBLE, GetRectCenter(gg_rct_Center_Vision), 650.)
        endif
        DestroyFogModifier(udg_BaseVisionFogModifier[GetPlayerId(Player(lopa)) + 1])
        lopa = lopa + 1
    endloop
endfunction

function Trig_GuardsExorcistDead_3sec_wait_Actions
    timer t = GetExpiredTimer()
    integer lopa = 0
    unit dammi = CreateUnit(Player($F), 'h00U', GetRectCenterX(gg_rct_cast_magi), GetRectCenterY(gg_rct_cast_magi), .0)
    group g = CreateGroup()
    unit Picked
    GroupEnumUnitsInRect(g, bj_mapInitialPlayableArea, null)
    loop
        Picked = FirstOfGroup(g)
        exitwhen Picked == null
        if GetUnitState(Picked, UNIT_STATE_LIFE) > .405 and GetPlayerId(GetOwningPlayer(Picked)) <= 8 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and GetUnitTypeId(Picked) != 'h00U' then
            KillUnit(Picked)
        endif
        GroupRemoveUnit(g, Picked)
    endloop
    loop
        exitwhen lopa > 8
        if GetLocalPlayer() == Player(lopa) then
            ClearTextMessages()
            DisplayTimedTextToPlayer(GetLocalPlayer(), .0, .0, 99999., "|cffff0000Все стражи-чародеи погибли, вы проиграли!!!|r")
            SetCameraTargetController(dammi, .0, .0, false)
        endif
        lopa = lopa + 1
    endloop
    t = CreateTimer()
    TimerStart(t, 2.5, false, function Trig_GuardsExorcistDead_2and5sec_wait_Actions)
endfunction

function Trig_GuardsExorcistDead_Actions
    timer t
    integer lopa = 0
    group g
    group g2
    unit Picked
    unit dammi
    timer t1
    integer h1
    if IsPlayerInForce(GetLocalPlayer(), udg_IGRAET) then
        udg_CountGuardsExorcist = udg_CountGuardsExorcist - 1
        DisplayTextToPlayer(GetLocalPlayer(), .0, .0, "|cff99ccffВНИМАНИЕ!!!|r")
        DisplayTextToPlayer(GetLocalPlayer(), .0, .0, "|cffff0000Один Из Стражей-Чародеев погиб!!!|r В живых осталось: |cff99ccff" + I2S(udg_CountGuardsExorcist) + "|r")
        PingMinimapEx(GetUnitX(GetDyingUnit()), GetUnitY(GetDyingUnit()), 5., $FE, 0, 0, true)
    endif
    loop
        exitwhen lopa > 8
        SetPlayerState(Player(lopa), PLAYER_STATE_RESOURCE_LUMBER, GetPlayerState(Player(lopa), PLAYER_STATE_RESOURCE_LUMBER) - 1)
        lopa = lopa + 1
    endloop
    if udg_CountGuardsExorcist == 4 or udg_CountGuardsExorcist == 1 then
        dammi = CreateUnit(Player(0), 'h00U', 1255., -5700., .0)
        UnitApplyTimedLife(dammi, 'BTLF', 5.)
        SetUnitScale(dammi, 3., 3., 3.)
        DestroyEffect(AddSpecialEffect("Effects\\TheHolyBomb.mdl", 1255., -5700.))
        DestroyEffect(AddSpecialEffect("Effects\\LightNova.mdl", 1255., -5700.))
        g = CreateGroup()
        GroupEnumUnitsInRange(g, 1255., -5700., 3000., null)
        loop
            Picked = FirstOfGroup(g)
            exitwhen Picked == null
            if GetUnitState(Picked, UNIT_STATE_LIFE) > .405 and Picked != null and GetPlayerId(GetOwningPlayer(Picked)) >= 9 and GetPlayerId(GetOwningPlayer(Picked)) != $F and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and GetUnitTypeId(Picked) != 'h00U' then
                StunUnitTimed(Picked, 10.)
                DestroyEffect(AddSpecialEffectTarget("Effects\\TheHolyBomb.mdl", Picked, "origin"))
                DestroyEffect(AddSpecialEffectTarget("Effects\\DivineRage.mdl", Picked, "origin"))
                SetUnitState(Picked, UNIT_STATE_LIFE, GetUnitState(Picked, UNIT_STATE_LIFE) * .5)
            endif
            GroupRemoveUnit(g, Picked)
        endloop
        GroupClear(g)
        DestroyGroup(g)
        Picked = null
        g = CreateGroup()
        g2 = CreateGroup()
        GroupAddGroup(udg_PortalCastersMagi, g2)
        loop
            Picked = FirstOfGroup(g2)
            exitwhen Picked == null
            if GetUnitState(Picked, UNIT_STATE_LIFE) > .405 and Picked != null then
                SetUnitLifeAndManaRegeneration(Picked, "life", 70)
                SaveEffectHandle(udg_hash, GetHandleId(Picked), $83, AddSpecialEffectTarget("Effects\\DivineBarrier.mdl", Picked, "origin"))
                GroupAddUnit(g, Picked)
            endif
            GroupRemoveUnit(g2, Picked)
        endloop
        t1 = CreateTimer()
        h1 = GetHandleId(t1)
        SaveGroupHandle(udg_hash, h1, 1, g)
        TimerStart(t1, 10., false, function Trig_GuardsExorcistDead_Removes_Buffs_Actions)
        GroupClear(g2)
        DestroyGroup(g2)
        Picked = null
    endif
    if udg_CountGuardsExorcist <= 0 then
        lopa = 0
        DisableTrigger(gg_trg_Hero_Dead)
        EnableTrigger(gg_trg_PauseUnitWhenDefeat)
        udg_IsGameEnd = true
        loop
            exitwhen lopa > 8
            if GetLocalPlayer() == Player(lopa) then
                PanCameraToTimed(GetRectCenterX(gg_rct_cast_magi), GetRectCenterY(gg_rct_cast_magi), 3.)
            endif
            lopa = lopa + 1
        endloop
        g = CreateGroup()
        GroupEnumUnitsInRect(g, bj_mapInitialPlayableArea, null)
        loop
            Picked = FirstOfGroup(g)
            exitwhen Picked == null
            if GetUnitState(Picked, UNIT_STATE_LIFE) > .405 and GetPlayerId(GetOwningPlayer(Picked)) <= 8 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and GetUnitTypeId(Picked) != 'h00U' then
                SetUnitPosition(Picked, GetRandomReal(GetRectCenterX(gg_rct_cast_magi) - 500., GetRectCenterX(gg_rct_cast_magi) + 500.), GetRandomReal(GetRectCenterY(gg_rct_cast_magi) - 500., GetRectCenterY(gg_rct_cast_magi) + 500.))
                DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Human\\MassTeleport\\MassTeleportTarget.mdl", GetUnitX(Picked), GetUnitY(Picked)))
                PauseUnit(Picked, true)
            endif
            GroupRemoveUnit(g, Picked)
        endloop
        t = CreateTimer()
        TimerStart(t, 3., false, function Trig_GuardsExorcistDead_3sec_wait_Actions)
    endif
endfunction

function Trig_GuardsExorcistDead_Conditions returns boolean
    return GetUnitTypeId(GetDyingUnit()) == 'h01K' or GetUnitTypeId(GetDyingUnit()) == 'e002' or GetUnitTypeId(GetDyingUnit()) == 'n00Y' or GetUnitTypeId(GetDyingUnit()) == 'o003'
endfunction

function InitTrig_GuardsExorcistDead
    integer index = 0
    gg_trg_GuardsExorcistDead = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_GuardsExorcistDead, Player(index), EVENT_PLAYER_UNIT_DEATH, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_GuardsExorcistDead, Condition(function Trig_GuardsExorcistDead_Conditions))
    TriggerAddAction(gg_trg_GuardsExorcistDead, function Trig_GuardsExorcistDead_Actions)
endfunction
