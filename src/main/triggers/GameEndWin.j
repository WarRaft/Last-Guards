trigger gg_trg_GameEndWin = null

function Trig_GameEndWin_Effects_Actions
    real x = GetRandomReal(GetRectCenterX(gg_rct_cast_magi) - 500., GetRectCenterX(gg_rct_cast_magi) + 500.)
    real y = GetRandomReal(GetRectCenterY(gg_rct_cast_magi) - 500., GetRectCenterY(gg_rct_cast_magi) + 500.)
    unit dammi = CreateUnit(Player($F), 'h00U', x, y, .0)
    unit dammi2 = CreateUnit(Player($F), 'h00U', x, y, .0)
    UnitApplyTimedLife(dammi, 'BTLF', 11.2)
    AddSpecialEffectTarget("Effects\\Win_Fireworks.mdx", dammi, "origin")
    SetUnitScale(dammi2, 3., 3., 3.)
    DestroyEffect(AddSpecialEffectTarget("Effects\\Fireworksblue.mdl", dammi2, "origin"))
endfunction

function Trig_GameEndWin_1and5sec_wait_Actions
    timer t = GetExpiredTimer()
    integer lopa = 0
    loop
        exitwhen lopa > 8
        if GetLocalPlayer() == Player(lopa) then
            DisplayTimedTextToPlayer(GetLocalPlayer(), .0, .0, 99999., "|cff99ccffНа этом моменте альфа версия карты заканчивается!!! Игрa завершена. Всем игрокам огромное спасибо за участие!!!!|r")
        endif
        lopa = lopa + 1
    endloop
    DestroyTimer(t)
    t = CreateTimer()
    TimerStart(t, .25, true, function Trig_GameEndWin_Effects_Actions)
endfunction

function Trig_GameEndWin_2sec_wait_Actions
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
            SetUnitInvulnerable(Picked, true)
            if GetUnitTypeId(Picked) == 'E004' or GetUnitTypeId(Picked) == 'H01I' or GetUnitTypeId(Picked) == 'N00W' or GetUnitTypeId(Picked) == 'E001' then
                SetUnitAnimation(Picked, "Stand")
            else
                SetUnitAnimation(Picked, "Stand Victory")
            endif
        endif
        GroupRemoveUnit(g, Picked)
    endloop
    GroupClear(g)
    DestroyGroup(g)
    loop
        exitwhen lopa > 8
        if GetLocalPlayer() == Player(lopa) then
            ClearTextMessages()
            DisplayTimedTextToPlayer(GetLocalPlayer(), .0, .0, 99999., "|cff00CD00Армия Тьмы уничтожена, чародеи живы и портал открыт...Вы победили!!!!!!|r")
            SetCameraTargetController(dammi, .0, .0, false)
        endif
        lopa = lopa + 1
    endloop
    t = CreateTimer()
    TimerStart(t, 1.5, false, function Trig_GameEndWin_1and5sec_wait_Actions)
endfunction

function Trig_GameEndWin_6and0sec_wait_Actions
    timer t
    integer lopa
    group g
    unit Picked
    lopa = 0
    EnableTrigger(gg_trg_PauseUnitWhenWin)
    udg_IsGameEnd = true
    loop
        exitwhen lopa > 8
        if GetLocalPlayer() == Player(lopa) then
            PanCameraToTimed(GetRectCenterX(gg_rct_cast_magi), GetRectCenterY(gg_rct_cast_magi), 2.)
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
    GroupClear(g)
    DestroyGroup(g)
    g = CreateGroup()
    GroupEnumUnitsInRect(g, bj_mapInitialPlayableArea, null)
    loop
        Picked = FirstOfGroup(g)
        exitwhen Picked == null
        if GetUnitState(Picked, UNIT_STATE_LIFE) > .405 and GetPlayerId(GetOwningPlayer(Picked)) >= 9 and GetPlayerId(GetOwningPlayer(Picked)) < $F and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and GetUnitTypeId(Picked) != 'h00U' then
            KillUnit(Picked)
        endif
        GroupRemoveUnit(g, Picked)
    endloop
    GroupClear(g)
    t = CreateTimer()
    TimerStart(t, 2., false, function Trig_GameEndWin_2sec_wait_Actions)
endfunction

function Trig_GameEndWin_Actions
    timer t
    t = CreateTimer()
    TimerStart(t, 6., false, function Trig_GameEndWin_6and0sec_wait_Actions)
endfunction

function InitTrig_GameEndWin
    gg_trg_GameEndWin = CreateTrigger()
    DisableTrigger(gg_trg_GameEndWin)
    TriggerAddAction(gg_trg_GameEndWin, function Trig_GameEndWin_Actions)
endfunction
