integer array udg_MultiBoard_Player_Deaths_Count
integer array udg_Hero_Respawn_Time
trigger gg_trg_Hero_Dead = null

function HaveAnyTimeTalisman returns real
    real respawn = .0
    group grp = CreateGroup()
    unit Picked
    GroupAddGroup(udg_Gruppa_HeroUnitov_Geroev, grp)
    loop
        Picked = FirstOfGroup(grp)
        exitwhen Picked == null
        if IsUnitType(Picked, UNIT_TYPE_HERO) and GetPlayerId(GetOwningPlayer(Picked)) <= 8 then
            if CountItemOfTypeOnUnit(Picked, 'I02R') > 0 and .1 > respawn then
                respawn = .1
            endif
            if CountItemOfTypeOnUnit(Picked, 'I02S') > 0 and .15 > respawn then
                respawn = .15
            endif
            if CountItemOfTypeOnUnit(Picked, 'I02W') > 0 and .2 > respawn then
                respawn = .2
            endif
            if CountItemOfTypeOnUnit(Picked, 'I02X') > 0 and .25 > respawn then
                respawn = .25
            endif
            if CountItemOfTypeOnUnit(Picked, 'I02Y') > 0 and .3 > respawn then
                respawn = .3
            endif
        endif
        GroupRemoveUnit(grp, Picked)
    endloop
    GroupClear(grp)
    DestroyGroup(grp)
    return respawn
endfunction

function Trig_Hero_Dead_MultiBoard_Check_Actions
    timer tmb = GetExpiredTimer()
    integer htmb = GetHandleId(tmb)
    real time = LoadReal(udg_hash, htmb, 1)
    integer pnumber = LoadInteger(udg_hash, htmb, 2)
    if time > 0 then
        time = time - 1
        SaveReal(udg_hash, htmb, 1, time)
        MultiboardSetItemValueBJ(udg_MultiBoard, 2, udg_PlayerNumberInMB[pnumber], udg_ColorString[pnumber] + GetPlayerName(Player(pnumber - 1)) + "|r (" + udg_ColorString[pnumber] + I2S(R2I(time)) + "|r)")
    else
        time = 0
        MultiboardSetItemValueBJ(udg_MultiBoard, 2, udg_PlayerNumberInMB[pnumber], udg_ColorString[pnumber] + GetPlayerName(Player(pnumber - 1)) + "|r")
        FlushChildHashtable(udg_hash, htmb)
        DestroyTimer(tmb)
    endif
    udg_Hero_Respawn_Time[pnumber] = R2I(time)
endfunction

function Trig_Hero_Dead_Timer2_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit u = LoadUnitHandle(udg_hash, h, 1)
    UnitRemoveAbility(u, 'Avul')
    DestroyTimer(t)
    FlushChildHashtable(udg_hash, h)
endfunction

function Trig_Hero_Dead_Timer_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit u = LoadUnitHandle(udg_hash, h, 1)
    real x = GetRectCenterX(gg_rct_Respawn_Heroes)
    real y = GetRectCenterY(gg_rct_Respawn_Heroes)
    timerdialog td = LoadTimerDialogHandle(udg_hash, h, 2)
    camerasetup theCam = CreateCameraSetup()
    TimerStart(t, 4., false, function Trig_Hero_Dead_Timer2_Actions)
    ReviveHero(u, x, y, true)
    SetUnitState(u, UNIT_STATE_MANA, GetUnitState(u, UNIT_STATE_MAX_MANA))
    SetUnitState(u, UNIT_STATE_LIFE, GetUnitState(u, UNIT_STATE_MAX_LIFE))
    UnitAddAbility(u, 'Avul')
    DisplayTextToPlayer(GetOwningPlayer(u), 500., 500, "|cFFFFFF00Ваш Герой Воскрешен!!!|r")
    if GetLocalPlayer() == GetOwningPlayer(u) and udg_IsGameEnd == false then
        CameraSetupSetField(theCam, CAMERA_FIELD_TARGET_DISTANCE, GetCameraField(CAMERA_FIELD_TARGET_DISTANCE), 0)
        CameraSetupSetField(theCam, CAMERA_FIELD_FARZ, GetCameraField(CAMERA_FIELD_FARZ), 0)
        CameraSetupSetField(theCam, CAMERA_FIELD_ZOFFSET, GetCameraField(CAMERA_FIELD_ZOFFSET), 0)
        CameraSetupSetField(theCam, CAMERA_FIELD_ANGLE_OF_ATTACK, bj_RADTODEG * GetCameraField(CAMERA_FIELD_ANGLE_OF_ATTACK), 0)
        CameraSetupSetField(theCam, CAMERA_FIELD_FIELD_OF_VIEW, bj_RADTODEG * GetCameraField(CAMERA_FIELD_FIELD_OF_VIEW), 0)
        CameraSetupSetField(theCam, CAMERA_FIELD_ROLL, bj_RADTODEG * GetCameraField(CAMERA_FIELD_ROLL), 0)
        CameraSetupSetField(theCam, CAMERA_FIELD_ROTATION, bj_RADTODEG * GetCameraField(CAMERA_FIELD_ROTATION), 0)
        CameraSetupSetDestPosition(theCam, GetUnitX(u), GetUnitY(u), 0)
        CameraSetupApplyForceDuration(theCam, true, 0)
        ClearSelection()
        SelectUnit(u, true)
    endif
    DestroyTimerDialog(td)
endfunction

function Trig_Hero_Dead_Conditions returns boolean
    return (IsUnitType(GetDyingUnit(), UNIT_TYPE_HERO) and IsUnitIllusion(GetDyingUnit()) == false and GetPlayerId(GetOwningPlayer(GetDyingUnit())) <= 8 and GetOwningPlayer(GetDyingUnit()) != Player($F) and GetOwningPlayer(GetDyingUnit()) != Player($B)) != null
endfunction

function Trig_Hero_Dead_Actions
    timer t = CreateTimer()
    timerdialog td = CreateTimerDialog(t)
    integer h = GetHandleId(t)
    unit u = GetDyingUnit()
    player p = GetOwningPlayer(u)
    integer pnumber = GetPlayerId(p) + 1
    timer tmb = CreateTimer()
    integer htmb = GetHandleId(tmb)
    real time = 5. + 2. * GetHeroLevel(u)
    if LoadReal(udg_hash, GetHandleId(u), 't') > .0 then
        time = R2I(time * (1. - LoadReal(udg_hash, GetHandleId(u), 't')))
        SaveReal(udg_hash, GetHandleId(u), 't', .0)
    endif
    time = time * (1. - HaveAnyTimeTalisman())
    SaveUnitHandle(udg_hash, h, 1, u)
    SaveTimerDialogHandle(udg_hash, h, 2, td)
    if pnumber <= 9 then
        udg_MultiBoard_Player_Deaths_Count[pnumber] = udg_MultiBoard_Player_Deaths_Count[pnumber] + 1
        MultiboardSetItemValueBJ(udg_MultiBoard, 4, udg_PlayerNumberInMB[pnumber], udg_ColorString[21] + I2S(udg_MultiBoard_Player_Deaths_Count[pnumber]) + "|r")
    endif
    TimerStart(t, time, false, function Trig_Hero_Dead_Timer_Actions)
    TimerDialogDisplay(td, false)
    TimerDialogSetTitle(td, "Respawn in:")
    if GetLocalPlayer() == p then
        TimerDialogDisplay(td, true)
        TimerDialogSetTitleColor(td, $FF, $E6, 80, 65)
        TimerDialogSetTimeColor(td, $FF, 45, 45, 20)
    endif
    if IsPlayerInForce(GetLocalPlayer(), udg_IGRAET) then
        DisplayTimedTextToPlayer(GetLocalPlayer(), .0, .0, 10., "Герой " + udg_Hero_Player_Color_String[pnumber] + GetUnitName(u) + "|r (" + udg_ColorString[pnumber] + GetPlayerName(p) + "|r) погибает!!!")
    endif
    udg_Hero_Respawn_Time[pnumber] = R2I(time)
    SaveReal(udg_hash, htmb, 1, time)
    SaveInteger(udg_hash, htmb, 2, pnumber)
    TimerStart(tmb, 1., true, function Trig_Hero_Dead_MultiBoard_Check_Actions)
endfunction

function InitTrig_Hero_Dead
    integer index = 0
    gg_trg_Hero_Dead = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Hero_Dead, Player(index), EVENT_PLAYER_UNIT_DEATH, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Hero_Dead, Condition(function Trig_Hero_Dead_Conditions))
    TriggerAddAction(gg_trg_Hero_Dead, function Trig_Hero_Dead_Actions)
endfunction
