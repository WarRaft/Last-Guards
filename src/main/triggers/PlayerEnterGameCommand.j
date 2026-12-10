trigger gg_trg_PlayerEnterGameCommand = null

function Trig_Unstuck_15sec_Actions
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

function Trig_PlayerEnterGameCommand_Actions
    player p = GetTriggerPlayer()
    string s = GetEventPlayerChatString()
    unit hero
    timer t
    boolean end
    integer random
    if s == "-r" or s == "-random" or s == "-р" or s == "-рандом" and udg_Is_Player_Got_Randomed[GetPlayerId(p) + 1] == false then
        udg_Is_Player_Got_Randomed[GetPlayerId(p) + 1] = true
        random = GetRandomInt(1, udg_Total_Heroes_Count)
        udg_Hero_Randomed = CreateUnit(p, udg_Heroes_Types[udg_Heroes_Random_Data[random]], 4925., 3900., .0)
        udg_Heroes_Random_Data[random] = udg_Heroes_Random_Data[udg_Total_Heroes_Count]
        udg_Total_Heroes_Count = udg_Total_Heroes_Count - 1
        TriggerExecute(gg_trg_Pick_Hero_Upgrade)
    endif
    if s == "-ms" or s == "-ск" or s == "-movespeed" or s == "-скорость" and udg_herounit[GetPlayerId(p) + 1] != null then
        DisplayTimedTextToPlayer(p, .0, .0, 5., GetUnitName(udg_herounit[GetPlayerId(p) + 1]) + " перемещается со скоростью = |cff99ccff" + I2S(R2I(GetUnitMoveSpeed(udg_herounit[GetPlayerId(p) + 1]))) + "|r")
    endif
    if s == "-c" or s == "-о" or s == "-clear" or s == "-очистить" then
        if GetLocalPlayer() == p then
            ClearTextMessages()
        endif
    endif
    if s == "-us" or s == "-unstuck" then
        if GetLocalPlayer() == p then
            DisplayTextToPlayer(p, .0, .0, "|cff99ccffВНИМАНИЕ!!!|r")
            DisplayTextToPlayer(p, .0, .0, "Ваш герой заморожен, через 15 секунд он будет перемещен в центр базы.")
        endif
        hero = udg_herounit[GetPlayerId(p) + 1]
        t = CreateTimer()
        PauseUnit(hero, true)
        SaveUnitHandle(udg_hash, GetHandleId(t), 1, hero)
        TimerStart(t, 15., false, function Trig_Unstuck_15sec_Actions)
    endif
    if s == "-shh" or s == "-show hero hints" then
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
    if s == "-fast start" or s == "-fs" or s == "+" then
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

function InitTrig_PlayerEnterGameCommand
    integer index = 0
    gg_trg_PlayerEnterGameCommand = CreateTrigger()
    loop
        TriggerRegisterPlayerChatEvent(gg_trg_PlayerEnterGameCommand, Player(index), "-", false)
        TriggerRegisterPlayerChatEvent(gg_trg_PlayerEnterGameCommand, Player(index), "+", true)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddAction(gg_trg_PlayerEnterGameCommand, function Trig_PlayerEnterGameCommand_Actions)
endfunction
