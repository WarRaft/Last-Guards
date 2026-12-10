trigger gg_trg_PlayerUseSpellGameCommand = null

function Trig_Unstuck_Ability_15sec_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit hero = LoadUnitHandle(udg_hash, h, 1)
    real x = GetRectCenterX(gg_rct_Respawn_Heroes)
    real y = GetRectCenterY(gg_rct_Respawn_Heroes)
    camerasetup theCam = CreateCameraSetup()
    PauseUnit(hero, false)
    SetUnitPosition(hero, x, y)
    if GetLocalPlayer() == GetOwningPlayer(hero) then
        DisplayTextToPlayer(GetOwningPlayer(hero), 0, 0, "|cff99ccffВНИМАНИЕ!!!|r|nВаш герой отморозился и был перемещен в центр базы.")
        CameraSetupSetField(theCam, CAMERA_FIELD_TARGET_DISTANCE, GetCameraField(CAMERA_FIELD_TARGET_DISTANCE), 0)
        CameraSetupSetField(theCam, CAMERA_FIELD_FARZ, GetCameraField(CAMERA_FIELD_FARZ), 0)
        CameraSetupSetField(theCam, CAMERA_FIELD_ZOFFSET, GetCameraField(CAMERA_FIELD_ZOFFSET), 0)
        CameraSetupSetField(theCam, CAMERA_FIELD_ANGLE_OF_ATTACK, bj_RADTODEG * GetCameraField(CAMERA_FIELD_ANGLE_OF_ATTACK), 0)
        CameraSetupSetField(theCam, CAMERA_FIELD_FIELD_OF_VIEW, bj_RADTODEG * GetCameraField(CAMERA_FIELD_FIELD_OF_VIEW), 0)
        CameraSetupSetField(theCam, CAMERA_FIELD_ROLL, bj_RADTODEG * GetCameraField(CAMERA_FIELD_ROLL), 0)
        CameraSetupSetField(theCam, CAMERA_FIELD_ROTATION, bj_RADTODEG * GetCameraField(CAMERA_FIELD_ROTATION), 0)
        CameraSetupSetDestPosition(theCam, x, y, 0)
        CameraSetupApplyForceDuration(theCam, true, 0)
        ClearSelection()
        SelectUnit(hero, true)
    endif
    DestroyTimer(t)
    FlushChildHashtable(udg_hash, h)
endfunction

function Trig_PlayerUseSpellGameCommand_Actions
    player p = GetOwningPlayer(GetSpellAbilityUnit())
    integer id = GetSpellAbilityId()
    unit hero
    timer t
    boolean end
    if id == 'A0MD' and udg_herounit[GetPlayerId(p) + 1] != null then
        DisplayTimedTextToPlayer(p, .0, .0, 5., GetUnitName(udg_herounit[GetPlayerId(p) + 1]) + " перемещается со скоростью = |cff99ccff" + I2S(R2I(GetUnitMoveSpeed(udg_herounit[GetPlayerId(p) + 1]))) + "|r")
    endif
    if id == 'A0MB' then
        if GetLocalPlayer() == p then
            ClearTextMessages()
        endif
    endif
    if id == 'A0ME' then
        if GetLocalPlayer() == p then
            DisplayTextToPlayer(p, .0, .0, "|cff99ccffВНИМАНИЕ!!!|r")
            DisplayTextToPlayer(p, .0, .0, "Ваш герой заморожен, через 15 секунд он будет перемещен в центр базы.")
        endif
        hero = udg_herounit[GetPlayerId(p) + 1]
        t = CreateTimer()
        PauseUnit(hero, true)
        SaveUnitHandle(udg_hash, GetHandleId(t), 1, hero)
        TimerStart(t, 15., false, function Trig_Unstuck_Ability_15sec_Actions)
    endif
    if id == 'A0MF' then
        end = false
        if udg_System_ShowAbil_And_Items_Hint[GetPlayerId(p) + 1] then
            if GetLocalPlayer() == p then
                DisplayTextToPlayer(GetLocalPlayer(), .0, .0, "Подсказки о покупке предметов и изучении способностей отключены.")
            endif
            end = true
            udg_System_ShowAbil_And_Items_Hint[GetPlayerId(p) + 1] = false
        endif
        if udg_System_ShowAbil_And_Items_Hint[GetPlayerId(p) + 1] == false and end == false then
            if GetLocalPlayer() == p then
                DisplayTextToPlayer(GetLocalPlayer(), .0, .0, "Подсказки о покупке предметов и изучении способностей включены.")
            endif
            udg_System_ShowAbil_And_Items_Hint[GetPlayerId(p) + 1] = true
        endif
    endif
    if id == 'A0MH' then
        if udg_Is_Player_Fast_Wave_Start[GetPlayerId(p) + 1] == false and udg_Is_Fast_Wave_Start_On_Off then
            udg_Count_Players_Fast_Wave_Start = udg_Count_Players_Fast_Wave_Start + 1
            udg_Is_Player_Fast_Wave_Start[GetPlayerId(p) + 1] = true
            DisplayTextToForce(bj_FORCE_ALL_PLAYERS, udg_ColorString[GetPlayerId(p) + 1] + (GetPlayerName(p) + ("|r |cFF969696хочет немедленно начать волну!|r (|Cfffed312" + (I2S(udg_Count_Players_Fast_Wave_Start) + ("|r|cFF969696/|r|Cfffed312" + (I2S(CountPlayersInForceBJ(udg_IGRAET)) + "|r )"))))))
            if udg_Count_Players_Fast_Wave_Start >= CountPlayersInForceBJ(udg_IGRAET) then
                StartTimerBJ(udg_Timer_Nomera_Volni, false, 1.)
            endif
        endif
    endif
endfunction

function Trig_PlayerUseSpellGameCommand_Conditions returns boolean
    return GetSpellAbilityId() == 'A0MD' or GetSpellAbilityId() == 'A0MB' or GetSpellAbilityId() == 'A0ME' or GetSpellAbilityId() == 'A0MF' or GetSpellAbilityId() == 'A0MH'
endfunction

function InitTrig_PlayerUseSpellGameCommand
    integer index = 0
    gg_trg_PlayerUseSpellGameCommand = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_PlayerUseSpellGameCommand, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_PlayerUseSpellGameCommand, Condition(function Trig_PlayerUseSpellGameCommand_Conditions))
    TriggerAddAction(gg_trg_PlayerUseSpellGameCommand, function Trig_PlayerUseSpellGameCommand_Actions)
endfunction
