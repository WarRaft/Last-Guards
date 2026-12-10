trigger gg_trg_Start_Duel = null

function Trig_Duel_WaitBeforeActions_Actions
    rect rct = gg_rct_Hero_Arena
    real x = GetRectCenterX(rct)
    real y = GetRectCenterY(rct)
    integer i = 0
    loop
        exitwhen i > 8
        if GetLocalPlayer() == Player(i) then
            ResetToGameCamera(.0)
            PanCameraToTimed(x, y, .0)
        endif
        i = i + 1
    endloop
    ExecuteFunc("Trig_Duel_Round_Actions")
    DestroyTimer(GetExpiredTimer())
endfunction

function Trig_Start_Duel_Actions
    integer i = 1
    integer schetchik = 0
    integer array number
    integer random = 0
    integer maksint
    integer array playernumber
    group g = CreateGroup()
    timer t = CreateTimer()
    player p1
    player p2
    integer emptyplayernumber
    rect rct = gg_rct_Hero_Arena
    real x = GetRectCenterX(rct)
    real y = GetRectCenterY(rct)
    integer h = GetHandleId(rct)
    GroupEnumUnitsInRange(g, .0, .0, 9999999., null)
    KillSummonsAndIllusions(g)
    loop
        exitwhen i > 9
        if udg_herounit[i] != null then
            ReviveHero(udg_herounit[i], .0, .0, false)
            ShowUnit(udg_herounit[i], false)
            schetchik = schetchik + 1
            number[schetchik] = schetchik
            playernumber[schetchik] = i
        endif
        i = i + 1
    endloop
    maksint = schetchik
    schetchik = schetchik
    emptyplayernumber = schetchik
    loop
        exitwhen schetchik <= 0
        random = GetRandomInt(1, maksint)
        if number[random] == random then
            SaveInteger(udg_hash, h, random, playernumber[schetchik])
            bj_lastCreatedFogModifier = CreateFogModifierRect(Player(playernumber[schetchik] - 1), FOG_OF_WAR_VISIBLE, rct, true, false)
            FogModifierStart(bj_lastCreatedFogModifier)
            SaveFogModifierHandle(udg_hash, h, 20 + random, bj_lastCreatedFogModifier)
            if GetLocalPlayer() == Player(playernumber[schetchik] - 1) then
                PanCameraToTimed(x, y, .0)
            endif
            if random == maksint and emptyplayernumber != 2 and emptyplayernumber != 4 and emptyplayernumber != 6 and emptyplayernumber != 8 then
                if GetLocalPlayer() == Player(playernumber[schetchik] - 1) then
                    DisplayTextToPlayer(Player(playernumber[schetchik] - 1), .0, .0, "К сожалению, вы не поучавствуете в дуэли, так как вам не хватило противника, но вы все равно получаете |cFFFFFF00" + I2S($C8 + udg_Nomer_samoi_volni * 'x') + " опыта|r и |cFFFFFF00" + I2S('d' + udg_Nomer_samoi_volni * 60) + " золота|r")
                endif
                AddHeroXP(udg_herounit[playernumber[schetchik]], $C8 + udg_Nomer_samoi_volni * 'x', false)
                SetPlayerState(Player(playernumber[schetchik] - 1), PLAYER_STATE_RESOURCE_GOLD, GetPlayerState(Player(playernumber[schetchik] - 1), PLAYER_STATE_RESOURCE_GOLD) + 'd' + udg_Nomer_samoi_volni * 60)
            endif
            schetchik = schetchik - 1
            number[random] = 0
        endif
    endloop
    if IsPlayerInForce(GetLocalPlayer(), bj_FORCE_ALL_PLAYERS) then
        DisplayTimedTextToPlayer(GetLocalPlayer(), 0, 0, 10., "Список Дуэлей:")
        SoundForPlayer(GetLocalPlayer(), 5)
    endif
    schetchik = 1
    loop
        exitwhen LoadInteger(udg_hash, h, schetchik) == 0 or LoadInteger(udg_hash, h, schetchik + 1) == 0
        p1 = Player(LoadInteger(udg_hash, h, schetchik) - 1)
        p2 = Player(LoadInteger(udg_hash, h, schetchik + 1) - 1)
        if IsPlayerInForce(GetLocalPlayer(), bj_FORCE_ALL_PLAYERS) then
            DisplayTextToPlayer(GetLocalPlayer(), 0, 0, "Дуэль №" + udg_ColorString[20] + I2S(R2I(schetchik / 2 + 1)) + "|r: " + udg_ColorString[GetPlayerId(p1) + 1] + GetPlayerName(p1) + "|r против " + udg_ColorString[GetPlayerId(p2) + 1] + GetPlayerName(p2) + "|r")
        endif
        schetchik = schetchik + 2
        p1 = null
        p2 = null
    endloop
    CinematicFadeBJ(1, .0, "ReplaceableTextures\\CameraMasks\\White_mask.blp", 0, 0, 0, 1)
    CinematicFadeBJ(0, 3., "ReplaceableTextures\\CameraMasks\\White_mask.blp", 0, 0, 0, 1)
    DisableTrigger(gg_trg_Hero_Dead)
    SaveInteger(udg_hash, h, $A, 1)
    SaveInteger(udg_hash, h, $B, maksint)
    SaveBoolean(udg_hash, h, $C, false)
    SaveBoolean(udg_hash, h, $D, false)
    EnableTrigger(gg_trg_Hero_Death_On_Duel)
    TimerStart(t, 3., false, function Trig_Duel_WaitBeforeActions_Actions)
endfunction

function InitTrig_Start_Duel
    gg_trg_Start_Duel = CreateTrigger()
    TriggerAddAction(gg_trg_Start_Duel, function Trig_Start_Duel_Actions)
endfunction
