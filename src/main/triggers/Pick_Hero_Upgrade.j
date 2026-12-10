trigger gg_trg_Pick_Hero_Upgrade = null

function MoveDammiReferencePanel_Timer
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit hero = LoadUnitHandle(udg_hash, h, 1)
    unit dammi = LoadUnitHandle(udg_hash, h, 2)
    real x = GetUnitX(hero)
    real y = GetUnitY(hero)
    boolean alife = LoadBoolean(udg_hash, h, 3)
    if GetUnitState(hero, UNIT_STATE_LIFE) < .405 and alife then
        ShowUnit(dammi, false)
        alife = false
        SaveBoolean(udg_hash, h, 3, alife)
    else
        if GetUnitState(hero, UNIT_STATE_LIFE) > .405 and alife == false then
            ShowUnit(dammi, true)
            alife = true
            SaveBoolean(udg_hash, h, 3, alife)
        endif
        SetUnitX(dammi, x)
        SetUnitY(dammi, y)
    endif
endfunction

function MoveDammiReferencePanel takes unit hero
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    unit dammi = CreateUnit(GetOwningPlayer(hero), 'h00C', GetUnitX(hero), GetUnitY(hero), .0)
    SaveUnitHandle(udg_hash, h, 1, hero)
    SaveUnitHandle(udg_hash, h, 2, dammi)
    SaveBoolean(udg_hash, h, 3, true)
    IssueImmediateOrderById(dammi, $D0057)
    TimerStart(t, 1., true, function MoveDammiReferencePanel_Timer)
endfunction

function Trig_Pick_Hero_Upgrade_Func006A
    SetPlayerTechMaxAllowed(GetEnumPlayer(), GetUnitTypeId(udg_Temp_Unit), 0)
endfunction

function Trig_Pick_Hero_Upgrade_Actions
    unit hero
    player p
    integer heroid
    integer pid
    boolean randomed = false
    if udg_Hero_Randomed != null then
        hero = udg_Hero_Randomed
        randomed = true
        udg_Hero_Randomed = null
    else
        hero = GetSoldUnit()
    endif
    p = GetOwningPlayer(hero)
    pid = GetPlayerId(p) + 1
    heroid = GetUnitTypeId(hero)
    udg_Temp_Unit = hero
    udg_Temp_Integer[1] = LoadInteger(udg_hash, heroid, 84)
    MultiboardSetItemIconBJ(udg_MultiBoard, 1, udg_PlayerNumberInMB[pid], udg_MutliBoardHeroIcon[udg_Temp_Integer[1]])
    MultiboardSetItemValueBJ(udg_MultiBoard, 6, udg_PlayerNumberInMB[pid], udg_ColorString[22] + "1|r")
    SetPlayerTechMaxAllowed(p, 'HERO', 0)
    ForForce(bj_FORCE_ALL_PLAYERS, function Trig_Pick_Hero_Upgrade_Func006A)
    ForceRemovePlayer(udg_Gruppa_Igrokov_Vibor_Heroev, p)
    if GetLocalPlayer() == p then
        ClearSelection()
        SelectUnit(hero, true)
        CameraSetupApplyForceDuration(gg_cam_Kamera_glavnoi_bazi, true, .0)
    endif
    bj_lastCreatedItem = CreateItem('I01E', .0, .0)
    UnitAddItem(hero, bj_lastCreatedItem)
    SetUnitPosition(hero, 1232., -6368.)
    RemoveUnit(udg_DummyHeroPick[pid])
    bj_lastCreatedFogModifier = CreateFogModifierRadius(p, FOG_OF_WAR_VISIBLE, 1024., -5696., 1700., true, false)
    FogModifierStart(bj_lastCreatedFogModifier)
    udg_BaseVisionFogModifier[pid] = bj_lastCreatedFogModifier
    MoveDammiReferencePanel(hero)
    if heroid == 'H01M' then
        SetUnitColor(hero, PLAYER_COLOR_RED)
        SaveStr(udg_hash, heroid, 91, "melee")
        SaveStr(udg_hash, heroid, 70, "str")
        udg_Hero_Player_Color_String[pid] = "|cFFC80000"
        if TriggerEvaluate(gg_trg_Guardsman_Load) then
            TriggerExecute(gg_trg_Guardsman_Load)
        endif
    endif
    if heroid == 'O005' then
        SetUnitColor(hero, ConvertPlayerColor($C))
        SaveStr(udg_hash, heroid, 91, "melee")
        SaveStr(udg_hash, heroid, 70, "str")
        ForceAddPlayer(udg_Drenor_Bull_Hint_Player_Group, p)
        udg_Hero_Player_Color_String[pid] = "|cFFF0692D"
        if TriggerEvaluate(gg_trg_Drenor_Bull_Load) then
            TriggerExecute(gg_trg_Drenor_Bull_Load)
        endif
    endif
    if heroid == 'O000' then
        SetUnitColor(hero, PLAYER_COLOR_ORANGE)
        SaveStr(udg_hash, heroid, 91, "melee")
        SaveStr(udg_hash, heroid, 70, "str")
        udg_Hero_Player_Color_String[pid] = "|cFFF89A00"
        if TriggerEvaluate(gg_trg_Paladin_Load) then
            TriggerExecute(gg_trg_Paladin_Load)
        endif
    endif
    if heroid == 'E005' then
        SetUnitColor(hero, PLAYER_COLOR_LIGHT_GRAY)
        SaveStr(udg_hash, heroid, 91, "melee")
        SaveStr(udg_hash, heroid, 70, "str")
        udg_Hero_Player_Color_String[pid] = "|cFFAFAFAF"
        SetUnitAnimation(hero, "stand")
        if TriggerEvaluate(gg_trg_Stone_Guard_Load) then
            TriggerExecute(gg_trg_Stone_Guard_Load)
        endif
    endif
    if heroid == 'N012' then
        SetUnitColor(hero, PLAYER_COLOR_RED)
        SaveStr(udg_hash, heroid, 91, "melee")
        SaveStr(udg_hash, heroid, 70, "agi")
        udg_Hero_Player_Color_String[pid] = "|cFFFF3200"
        if TriggerEvaluate(gg_trg_BladeMaster_Load) then
            TriggerExecute(gg_trg_BladeMaster_Load)
        endif
    endif
    if heroid == 'E004' then
        SetUnitColor(hero, PLAYER_COLOR_PINK)
        SaveStr(udg_hash, heroid, 91, "melee")
        SaveStr(udg_hash, heroid, 70, "agi")
        udg_Hero_Player_Color_String[pid] = "|cFFB496AF"
        if TriggerEvaluate(gg_trg_Illusionist_Load) then
            TriggerExecute(gg_trg_Illusionist_Load)
        endif
    endif
    if heroid == 'H01L' then
        SetUnitColor(hero, PLAYER_COLOR_BLUE)
        SaveStr(udg_hash, heroid, 91, "ranged")
        SaveStr(udg_hash, heroid, 70, "agi")
        udg_Hero_Player_Color_String[pid] = "|cFF146EE6"
        if TriggerEvaluate(gg_trg_Ranger_Load) then
            TriggerExecute(gg_trg_Ranger_Load)
        endif
    endif
    if heroid == 'E007' then
        SetUnitColor(hero, PLAYER_COLOR_PURPLE)
        SaveStr(udg_hash, heroid, 91, "ranged")
        SaveStr(udg_hash, heroid, 70, "agi")
        udg_Hero_Player_Color_String[pid] = "|cFF9664FF"
        if TriggerEvaluate(gg_trg_MoonWarrior_Load) then
            TriggerExecute(gg_trg_MoonWarrior_Load)
        endif
    endif
    if heroid == 'E001' then
        SetUnitColor(hero, PLAYER_COLOR_YELLOW)
        SaveStr(udg_hash, heroid, 91, "ranged")
        SaveStr(udg_hash, heroid, 70, "int")
        udg_Hero_Player_Color_String[pid] = "|cFFFFFF64"
        if TriggerEvaluate(gg_trg_Healer_Load) then
            TriggerExecute(gg_trg_Healer_Load)
        endif
    endif
    if heroid == 'H01I' then
        SetUnitColor(hero, PLAYER_COLOR_CYAN)
        SaveStr(udg_hash, heroid, 91, "ranged")
        SaveStr(udg_hash, heroid, 70, "int")
        udg_Hero_Player_Color_String[pid] = "|cFF64DCFA"
        if TriggerEvaluate(gg_trg_Water_Elemental_Load) then
            TriggerExecute(gg_trg_Water_Elemental_Load)
        endif
    endif
    if heroid == 'N00W' then
        SetUnitColor(hero, PLAYER_COLOR_LIGHT_GRAY)
        SaveStr(udg_hash, heroid, 91, "ranged")
        SaveStr(udg_hash, heroid, 70, "int")
        udg_Hero_Player_Color_String[pid] = "|cFF9696AF"
        if TriggerEvaluate(gg_trg_Master_of_Lightnings_Load) then
            TriggerExecute(gg_trg_Master_of_Lightnings_Load)
        endif
    endif
    if heroid == 'E003' then
        SetUnitColor(hero, PLAYER_COLOR_GREEN)
        SaveStr(udg_hash, heroid, 91, "ranged")
        SaveStr(udg_hash, heroid, 70, "int")
        udg_Hero_Player_Color_String[pid] = "|cff00CD00"
        if TriggerEvaluate(gg_trg_Archdruid_Load) then
            TriggerExecute(gg_trg_Archdruid_Load)
        endif
    endif
    if heroid == 'O001' then
        SetUnitColor(hero, PLAYER_COLOR_ORANGE)
        SaveStr(udg_hash, heroid, 91, "ranged")
        SaveStr(udg_hash, heroid, 70, "int")
        udg_Hero_Player_Color_String[pid] = "|cffEE9A00"
        if TriggerEvaluate(gg_trg_SpiritBreaker_Load) then
            TriggerExecute(gg_trg_SpiritBreaker_Load)
        endif
    endif
    if heroid == 'E008' then
        SetUnitColor(hero, PLAYER_COLOR_LIGHT_BLUE)
        SaveStr(udg_hash, heroid, 91, "melee")
        SaveStr(udg_hash, heroid, 70, "agi")
        udg_Hero_Player_Color_String[pid] = "|cffB0E2FF"
        if TriggerEvaluate(gg_trg_Warden_Load) then
            TriggerExecute(gg_trg_Warden_Load)
        endif
    endif
    if heroid == 'H00O' then
        SetUnitColor(hero, PLAYER_COLOR_YELLOW)
        SaveStr(udg_hash, heroid, 91, "melee")
        SaveStr(udg_hash, heroid, 70, "str")
        udg_Hero_Player_Color_String[pid] = "|cFFFFE150"
        if TriggerEvaluate(gg_trg_Marshal_Load) then
            TriggerExecute(gg_trg_Marshal_Load)
        endif
    endif
    if heroid == 'H00Q' then
        SetUnitColor(hero, PLAYER_COLOR_BLUE)
        udg_Hero_Player_Color_String[pid] = "|cFF6496FF"
        SaveStr(udg_hash, heroid, 70, "int")
        SaveStr(udg_hash, heroid, 91, "ranged")
        if TriggerEvaluate(gg_trg_Load_ArchMage) then
            TriggerExecute(gg_trg_Load_ArchMage)
        endif
    endif
    if heroid == 'N01T' then
        SetUnitColor(hero, PLAYER_COLOR_AQUA)
        udg_Hero_Player_Color_String[pid] = "|cFF00C800"
        SaveStr(udg_hash, heroid, 70, "str")
        SaveStr(udg_hash, heroid, 91, "melee")
        if TriggerEvaluate(gg_trg_Load_Alchemist) then
            TriggerExecute(gg_trg_Load_Alchemist)
        endif
    endif
    if heroid == 'H00R' then
        SetUnitColor(hero, PLAYER_COLOR_LIGHT_BLUE)
        SaveStr(udg_hash, heroid, 91, "ranged")
        SaveStr(udg_hash, heroid, 70, "agi")
        udg_Hero_Player_Color_String[pid] = "|cffC0C0C0"
        if TriggerEvaluate(gg_trg_Load_Sniper) then
            TriggerExecute(gg_trg_Load_Sniper)
        endif
    endif
    udg_Is_Player_Got_Randomed[pid] = true
    udg_Heroes_Random_Data[LoadInteger(udg_hash, heroid, 84)] = udg_Heroes_Random_Data[udg_Total_Heroes_Count]
    udg_Total_Heroes_Count = udg_Total_Heroes_Count - 1
    if randomed == false and IsPlayerInForce(GetLocalPlayer(), bj_FORCE_ALL_PLAYERS) then
        DisplayTextToPlayer(GetLocalPlayer(), 0, 0, udg_ColorString[pid] + GetPlayerName(p) + "|r выбрал героя: " + udg_Hero_Player_Color_String[pid] + GetUnitName(hero) + "|r")
    endif
    if randomed and IsPlayerInForce(GetLocalPlayer(), bj_FORCE_ALL_PLAYERS) then
        DisplayTextToPlayer(GetLocalPlayer(), 0, 0, udg_ColorString[pid] + GetPlayerName(p) + "|r наугад выбрал героя: " + udg_Hero_Player_Color_String[pid] + GetUnitName(hero) + "|r")
    endif
    if randomed then
        SetPlayerState(p, PLAYER_STATE_RESOURCE_GOLD, GetPlayerState(p, PLAYER_STATE_RESOURCE_GOLD) + $FA)
        if GetLocalPlayer() == p then
            DisplayTimedTextToPlayer(GetLocalPlayer(), 0, 0, 10., "За случайный выбор героя вы получили |cFFFFFF00+250|r золота!")
        endif
    endif
endfunction

function Trig_Pick_Hero_Upgrade_Conditions returns boolean
    return (IsUnitType(GetSoldUnit(), UNIT_TYPE_HERO) and IsPlayerInForce(GetOwningPlayer(GetSoldUnit()), udg_Gruppa_Igrokov_Vibor_Heroev)) != null
endfunction

function InitTrig_Pick_Hero_Upgrade
    integer index = 0
    gg_trg_Pick_Hero_Upgrade = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Pick_Hero_Upgrade, Player(index), EVENT_PLAYER_UNIT_SELL, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Pick_Hero_Upgrade, Condition(function Trig_Pick_Hero_Upgrade_Conditions))
    TriggerAddAction(gg_trg_Pick_Hero_Upgrade, function Trig_Pick_Hero_Upgrade_Actions)
endfunction
