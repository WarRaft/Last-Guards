trigger gg_trg_Nachalo_Eiti_aren = null

function Trig_EitiArenaRemovesAllItems_Actions
    RemoveItem(GetEnumItem())
endfunction

function Trig_TimerEitiAreniTheEnd3_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    timerdialog td = LoadTimerDialogHandle(udg_hash, GetHandleId(gg_rct_Event_Bonus_Etei_arena_1), $B)
    group gruppa = CreateGroup()
    unit Picked
    real xc = GetRectCenterX(gg_rct_Respawn_Heroes)
    real yc = GetRectCenterY(gg_rct_Respawn_Heroes)
    real perekluchatel = .0
    GroupAddGroup(udg_Gruppa_HeroUnitov_Geroev, gruppa)
    loop
        Picked = FirstOfGroup(gruppa)
        exitwhen Picked == null
        DestroyFogModifier(LoadFogModifierHandle(udg_hash, GetHandleId(Picked), $AB))
        if perekluchatel >= 0 then
            perekluchatel = -perekluchatel
            perekluchatel = perekluchatel - 50.
        else
            perekluchatel = -perekluchatel
            perekluchatel = perekluchatel + 50.
        endif
        xc = GetRectCenterX(gg_rct_Respawn_Heroes) + perekluchatel
        yc = GetRectCenterY(gg_rct_Respawn_Heroes)
        SetUnitPosition(Picked, xc, yc)
        SetUnitFacing(Picked, 270.)
        SetUnitState(Picked, UNIT_STATE_LIFE, $540BE3FF)
        SetUnitState(Picked, UNIT_STATE_MANA, $540BE3FF)
        ShowUnit(Picked, true)
        PauseUnit(Picked, false)
        if GetLocalPlayer() == GetOwningPlayer(Picked) then
            ResetToGameCamera(.0)
            PanCameraToTimed(xc, yc, .0)
            ClearSelection()
            SelectUnit(Picked, true)
        endif
        GroupRemoveUnit(gruppa, Picked)
    endloop
    EnumItemsInRect(gg_rct_Event_Bonus_Etei_arena_1, null, function Trig_EitiArenaRemovesAllItems_Actions)
    StartTimerBJ(udg_Timer_Nomera_Volni, false, 75.)
    CreateTimerDialogBJ(udg_Timer_Nomera_Volni, "Волна № |cFFFF0000" + (I2S(udg_Nomer_samoi_volni) + "|r"))
    udg_TimerDialog_Nomera_Volni = bj_lastCreatedTimerDialog
    TimerDialogSetTimeColorBJ(udg_TimerDialog_Nomera_Volni, 'd', 90., 30., 20.)
    udg_Is_Fast_Wave_Start_On_Off = true
    udg_Is_Eiti_Arena_Already_Go = false
    KillUnit(LoadUnitHandle(udg_hash, GetHandleId(gg_rct_Event_Bonus_Etei_arena_1), $C))
    KillUnit(LoadUnitHandle(udg_hash, GetHandleId(gg_rct_Event_Bonus_Etei_arena_1), $D))
    EnableTrigger(gg_trg_Hero_Dead)
    DestroyTimerDialog(td)
    DestroyTimer(t)
    FlushChildHashtable(udg_hash, h)
endfunction

function Trig_TimerEitiAreniTheEnd2_Actions
    timer t2 = CreateTimer()
    TimerStart(t2, 1.25, false, function Trig_TimerEitiAreniTheEnd3_Actions)
endfunction

function Trig_TimerEitiAreniTheEnd_ForForce
    bj_forLoopAIndex = 1
    loop
        exitwhen bj_forLoopAIndex > 9
        SetPlayerAllianceStateBJ(GetEnumPlayer(), Player(bj_forLoopAIndex - 1), 3)
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
endfunction

function Trig_TimerEitiAreniTheEnd_Actions
    unit Picked
    group gruppa = CreateGroup()
    real angle = 0
    real x = GetRectCenterX(gg_rct_Event_Bonus_Etei_arena_1)
    real y = GetRectCenterY(gg_rct_Event_Bonus_Etei_arena_1)
    real xu
    real yu
    integer play = 0
    integer hhero = 0
    texttag txt = CreateTextTag()
    real vel = .0221875
    real xvel = vel * Cos(angle * bj_DEGTORAD)
    real yvel = vel * Sin(angle * bj_DEGTORAD)
    timer t2 = CreateTimer()
    real anglestep = 360. / CountPlayersInForceBJ(udg_IGRAET)
    ForForce(udg_IGRAET, function Trig_TimerEitiAreniTheEnd_ForForce)
    GroupAddGroup(udg_Gruppa_HeroUnitov_Geroev, gruppa)
    TimerStart(t2, 4., false, function Trig_TimerEitiAreniTheEnd2_Actions)
    loop
        Picked = FirstOfGroup(gruppa)
        exitwhen Picked == null
        angle = angle + anglestep
        SetUnitPosition(Picked, x + 400 * Cos(angle * bj_DEGTORAD), y + 400 * Sin(angle * bj_DEGTORAD))
        ReviveHero(Picked, x + 400 * Cos(angle * bj_DEGTORAD), y + 400 * Sin(angle * bj_DEGTORAD), true)
        SetUnitFacing(Picked, bj_RADTODEG * Atan2(y - GetUnitY(Picked), x - GetUnitX(Picked)))
        SetUnitState(Picked, UNIT_STATE_LIFE, $540BE3FF)
        SetUnitState(Picked, UNIT_STATE_MANA, $540BE3FF)
        if GetLocalPlayer() == GetOwningPlayer(Picked) then
            PanCameraToTimed(x, y, .0)
        endif
        GroupRemoveUnit(gruppa, Picked)
    endloop
    GroupEnumUnitsInRect(gruppa, gg_rct_Event_Bonus_Etei_arena_1, null)
    KillSummonsAndIllusions(gruppa)
    gruppa = CreateGroup()
    GroupEnumUnitsInRect(gruppa, gg_rct_Event_Bonus_Etei_arena_1, null)
    loop
        Picked = FirstOfGroup(gruppa)
        exitwhen Picked == null
        if GetUnitTypeId(Picked) != 'h00C' and GetUnitTypeId(Picked) != 'h00B' then
            PauseUnit(Picked, true)
        endif
        GroupRemoveUnit(gruppa, Picked)
    endloop
    GroupAddGroup(udg_Gruppa_HeroUnitov_Geroev, gruppa)
    loop
        Picked = FirstOfGroup(gruppa)
        exitwhen Picked == null
        hhero = GetHandleId(Picked)
        play = LoadInteger(udg_hash, hhero, 1)
        if play == 2 or play == 1 or play == 0 then
            xu = GetUnitX(Picked)
            yu = GetUnitY(Picked)
            SetTextTagText(txt, "|cFFFFFF00+650|r", .045)
            SetTextTagPos(txt, xu, yu, .0)
            SetTextTagColor(txt, 0, 0, 0, 50)
            SetTextTagVelocity(txt, xvel, yvel)
            SetTextTagPermanent(txt, false)
            SetTextTagLifespan(txt, 4.)
            SetTextTagFadepoint(txt, .0)
            txt = CreateTextTag()
            SetPlayerState(GetOwningPlayer(Picked), PLAYER_STATE_RESOURCE_GOLD, GetPlayerState(GetOwningPlayer(Picked), PLAYER_STATE_RESOURCE_GOLD) + 650)
            if GetLocalPlayer() == GetOwningPlayer(Picked) then
                DisplayTextToPlayer(GetLocalPlayer(), 0, 0, "Вы получили " + udg_ColorString[23] + I2S(650) + " золота|r!!!")
            endif
        endif
        GroupRemoveUnit(gruppa, Picked)
    endloop
    GroupClear(gruppa)
    DestroyGroup(gruppa)
endfunction

function Trig_Nachalo_Eiti_aren_Actions_Periodic
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    integer timeout = LoadInteger(udg_hash, h, 3)
    rect rct = gg_rct_Event_Bonus_Etei_arena_1
    real minx = GetRectMinX(rct)
    real maxx = GetRectMaxX(rct)
    real miny = GetRectMinY(rct)
    real maxy = GetRectMaxY(rct)
    real x = GetRandomReal(minx, maxx)
    real y = GetRandomReal(miny, maxy)
    integer random = R2I($F + 5 * CountPlayersInForceBJ(udg_IGRAET))
    integer randomgold = GetRandomInt(1, R2I(30 - 3 * CountPlayersInForceBJ(udg_IGRAET)))
    integer o = GetHandleId(udg_Gruppa_HeroUnitov_Geroev)
    integer ff = 0
    timer t2 = LoadTimerHandle(udg_hash, h, 8)
    group gruppa = CreateGroup()
    unit Picked
    real xt
    real yt
    GroupAddGroup(udg_Gruppa_HeroUnitov_Geroev, gruppa)
    loop
        Picked = FirstOfGroup(gruppa)
        exitwhen Picked == null
        xt = GetUnitX(Picked)
        yt = GetUnitY(Picked)
        if not (GetRectMinX(gg_rct_Event_Bonus_Etei_arena_1) <= xt and xt <= GetRectMaxX(gg_rct_Event_Bonus_Etei_arena_1) and GetRectMinY(gg_rct_Event_Bonus_Etei_arena_1) <= yt and yt <= GetRectMaxY(gg_rct_Event_Bonus_Etei_arena_1)) then
            SetUnitPosition(Picked, 4250., 800.)
            if GetLocalPlayer() == GetOwningPlayer(Picked) then
                PanCameraToTimed(4250., 800., .0)
            endif
            DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Human\\MassTeleport\\MassTeleportTarget.mdl", 4250., 800.))
        endif
        GroupRemoveUnit(gruppa, Picked)
    endloop
    ff = LoadInteger(udg_hash, o, 2)
    if randomgold <= 3 then
        CreateItem('I03B', x, y)
    endif
    if randomgold == 4 then
        CreateItem('I03A', x, y)
    endif
    SaveInteger(udg_hash, h, 3, timeout - 1)
    x = GetRandomReal(minx + 200., maxx - 200.)
    y = GetRandomReal(miny + 200., maxy - 200.)
    if GetRandomInt(1, 'd') <= random then
        CreatePotion(x, y, 1, 6)
    endif
    if timeout <= 0 then
        DestroyTimer(t)
        FlushChildHashtable(udg_hash, h)
    endif
    if ff == 1 then
        TimerStart(t2, .05, false, function Trig_TimerEitiAreniTheEnd_Actions)
    endif
    GroupClear(gruppa)
    DestroyGroup(gruppa)
endfunction

function Trig_Nachalo_Eiti_aren2_Actions
    timer t3 = GetExpiredTimer()
    integer h = GetHandleId(t3)
    unit Picked
    group gruppa = CreateGroup()
    real xtop = GetRectCenterX(gg_rct_Oblast_Teleporta_Arena_Top)
    real ytop = GetRectCenterY(gg_rct_Oblast_Teleporta_Arena_Top)
    real xbot = GetRectCenterX(gg_rct_Oblast_Teleporta_Arena_Bot)
    real ybot = GetRectCenterY(gg_rct_Oblast_Teleporta_Arena_Bot)
    timer t = LoadTimerHandle(udg_hash, h, 1)
    timer t2 = LoadTimerHandle(udg_hash, h, 2)
    timerdialog td = LoadTimerDialogHandle(udg_hash, h, 3)
    unit portal
    GroupEnumUnitsInRect(gruppa, gg_rct_Event_Bonus_Etei_arena_1, null)
    loop
        Picked = FirstOfGroup(gruppa)
        exitwhen Picked == null
        PauseUnit(Picked, false)
        GroupRemoveUnit(gruppa, Picked)
    endloop
    portal = CreateUnit(Player($F), 'h012', xtop, ytop, .0)
    SaveUnitHandle(udg_hash, GetHandleId(gg_rct_Event_Bonus_Etei_arena_1), $C, portal)
    portal = CreateUnit(Player($F), 'h012', xbot, ybot, .0)
    SaveUnitHandle(udg_hash, GetHandleId(gg_rct_Event_Bonus_Etei_arena_1), $D, portal)
    TimerStart(t2, 90., false, function Trig_TimerEitiAreniTheEnd_Actions)
    TimerDialogSetTitle(td, "Time Remaining:")
    TimerDialogDisplay(td, true)
    TimerDialogSetTimeColor(td, $FF, 30, 30, $A)
    SaveTimerDialogHandle(udg_hash, GetHandleId(gg_rct_Event_Bonus_Etei_arena_1), $B, td)
    TimerStart(t, .5, true, function Trig_Nachalo_Eiti_aren_Actions_Periodic)
    GroupClear(gruppa)
    DestroyGroup(gruppa)
endfunction

function Trig_Nachalo_Eiti_aren_FuncForGroup
    bj_forLoopAIndex = 1
    loop
        exitwhen bj_forLoopAIndex > 9
        if GetEnumPlayer() != Player(bj_forLoopAIndex - 1) then
            SetPlayerAllianceStateBJ(GetEnumPlayer(), Player(bj_forLoopAIndex - 1), 0)
        endif
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
endfunction

function Trig_Nachalo_Eiti_aren_Actions
    real angle = 0
    real x = GetRectCenterX(gg_rct_Event_Bonus_Etei_arena_1)
    real y = GetRectCenterY(gg_rct_Event_Bonus_Etei_arena_1)
    unit Picked
    timer t2 = CreateTimer()
    timerdialog td = CreateTimerDialog(t2)
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    timer t3 = CreateTimer()
    integer h3 = GetHandleId(t3)
    group gruppa = CreateGroup()
    group grupa = CreateGroup()
    integer I = 0
    integer lvl = 0
    integer hhero
    real anglestep = 360. / CountPlayersInForceBJ(udg_IGRAET)
    integer o = GetHandleId(udg_Gruppa_HeroUnitov_Geroev)
    GroupAddGroup(udg_Gruppa_HeroUnitov_Geroev, gruppa)
    GroupAddGroup(udg_Gruppa_HeroUnitov_Geroev, grupa)
    SaveInteger(udg_hash, h, 3, $B4)
    SaveInteger(udg_hash, h, 4, lvl)
    SaveInteger(udg_hash, h, 5, I)
    SaveReal(udg_hash, h, 6, x)
    SaveReal(udg_hash, h, 7, y)
    SaveTimerHandle(udg_hash, h, 8, t)
    SaveGroupHandle(udg_hash, o, 1, grupa)
    DisableTrigger(gg_trg_Hero_Dead)
    ForForce(udg_IGRAET, function Trig_Nachalo_Eiti_aren_FuncForGroup)
    if IsPlayerInForce(GetLocalPlayer(), bj_FORCE_ALL_PLAYERS) then
        DisplayTextToPlayer(GetLocalPlayer(), 0, 0, "Добро Пожаловать на |cFFFFDC00Золотую Поляну|r!!!")
        DisplayTextToPlayer(GetLocalPlayer(), 0, 0, "Здесь каждый играет сам за себя. Постарайтесь выжить указанное время и собрать как можно больше золотых монеток. Удачи!")
    endif
    loop
        Picked = FirstOfGroup(gruppa)
        exitwhen Picked == null
        hhero = GetHandleId(Picked)
        SaveInteger(udg_hash, hhero, 1, 0)
        angle = angle + anglestep
        SetUnitPosition(Picked, x + 400 * Cos(angle * bj_DEGTORAD), y + 400 * Sin(angle * bj_DEGTORAD))
        SetUnitFacing(Picked, bj_RADTODEG * Atan2(y - GetUnitY(Picked), x - GetUnitX(Picked)))
        bj_lastCreatedFogModifier = CreateFogModifierRect(GetOwningPlayer(Picked), FOG_OF_WAR_VISIBLE, gg_rct_Event_Bonus_Etei_arena_1, true, false)
        FogModifierStart(bj_lastCreatedFogModifier)
        SaveFogModifierHandle(udg_hash, GetHandleId(Picked), $AB, bj_lastCreatedFogModifier)
        if GetLocalPlayer() == GetOwningPlayer(Picked) then
            SoundForPlayer(GetOwningPlayer(Picked), 7)
            ClearSelection()
            SelectUnit(Picked, true)
            PanCameraToTimed(x, y, .0)
        endif
        GroupRemoveUnit(gruppa, Picked)
    endloop
    GroupEnumUnitsInRange(gruppa, 0, 0, 99999, null)
    KillSummonsAndIllusions(gruppa)
    gruppa = CreateGroup()
    GroupEnumUnitsInRect(gruppa, gg_rct_Event_Bonus_Etei_arena_1, null)
    loop
        Picked = FirstOfGroup(gruppa)
        exitwhen Picked == null
        PauseUnit(Picked, true)
        GroupRemoveUnit(gruppa, Picked)
    endloop
    SaveTimerHandle(udg_hash, h3, 1, t)
    SaveTimerHandle(udg_hash, h3, 2, t2)
    SaveTimerDialogHandle(udg_hash, h3, 3, td)
    udg_Is_Eiti_Arena_Already_Go = true
    TimerStart(t3, 5., false, function Trig_Nachalo_Eiti_aren2_Actions)
    GroupClear(gruppa)
    DestroyGroup(gruppa)
endfunction

function InitTrig_Nachalo_Eiti_aren
    gg_trg_Nachalo_Eiti_aren = CreateTrigger()
    TriggerAddAction(gg_trg_Nachalo_Eiti_aren, function Trig_Nachalo_Eiti_aren_Actions)
endfunction
