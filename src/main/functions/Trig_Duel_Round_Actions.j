function Trig_Duel_Checking_On_HighGround_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit hero1 = LoadUnitHandle(udg_hash, h, 1)
    unit hero2 = LoadUnitHandle(udg_hash, h, 2)
    real x1 = GetUnitX(hero1)
    real y1 = GetUnitY(hero1)
    real x2 = GetUnitX(hero2)
    real y2 = GetUnitY(hero2)
    integer h2 = LoadInteger(udg_hash, h, 3)
    if LoadBoolean(udg_hash, h2, $D) == false then
        if not (GetRectMinX(gg_rct_Hero_Arena) <= x1 and x1 <= GetRectMaxX(gg_rct_Hero_Arena) and GetRectMinY(gg_rct_Hero_Arena) <= y1 and y1 <= GetRectMaxY(gg_rct_Hero_Arena)) then
            SetUnitPosition(hero1, 2000., 2950.)
            if GetLocalPlayer() == GetOwningPlayer(hero1) then
                PanCameraToTimed(2000., 2950., .0)
            endif
            DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Human\\MassTeleport\\MassTeleportTarget.mdl", 2000., 2950.))
        endif
        if not (GetRectMinX(gg_rct_Hero_Arena) <= x2 and x2 <= GetRectMaxX(gg_rct_Hero_Arena) and GetRectMinY(gg_rct_Hero_Arena) <= y2 and y2 <= GetRectMaxY(gg_rct_Hero_Arena)) then
            SetUnitPosition(hero2, 2000., 2950.)
            if GetLocalPlayer() == GetOwningPlayer(hero2) then
                PanCameraToTimed(2000., 2950., .0)
            endif
            DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Human\\MassTeleport\\MassTeleportTarget.mdl", 2000., 2950.))
        endif
    else
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    endif
endfunction

function Trig_Duel_Timer_Dialog_Destroy_2sec_wait_Actions
    timer t2secwait = GetExpiredTimer()
    ExecuteFunc("Trig_Hero_Death_On_Duel_2secwait_Actions")
    DestroyTimer(t2secwait)
endfunction

function Trig_Duel_Timer_Dialog_Destroy_Actions
    rect rct = gg_rct_Hero_Arena
    integer h = GetHandleId(rct)
    timer t = GetExpiredTimer()
    integer ht = GetHandleId(t)
    timerdialog td = LoadTimerDialogHandle(udg_hash, ht, 1)
    timer t2secwait = CreateTimer()
    integer counterduel = LoadInteger(udg_hash, h, $A)
    unit hero1 = udg_herounit[LoadInteger(udg_hash, h, counterduel)]
    unit hero2 = udg_herounit[LoadInteger(udg_hash, h, counterduel + 1)]
    player pw = GetOwningPlayer(hero1)
    player pd = GetOwningPlayer(hero2)
    integer gold = $96 + udg_Nomer_samoi_volni * 60
    integer xp = 300 + udg_Nomer_samoi_volni * 'd'
    if LoadBoolean(udg_hash, h, $D) == false then
        SaveBoolean(udg_hash, h, $D, true)
        DestroyTimerDialog(td)
        CinematicFadeBJ(1, 2.5, "ReplaceableTextures\\CameraMasks\\White_mask.blp", 0, 0, 0, 1)
        TimerStart(t2secwait, 2.5, false, function Trig_Duel_Timer_Dialog_Destroy_2sec_wait_Actions)
        SetUnitInvulnerable(hero1, true)
        SetUnitInvulnerable(hero2, true)
        if IsPlayerInForce(GetLocalPlayer(), bj_FORCE_ALL_PLAYERS) then
            DisplayTextToPlayer(GetLocalPlayer(), 0, 0, "Дуэль закончилась вничью")
        endif
        if GetLocalPlayer() == pw then
            DisplayTextToPlayer(pw, .0, .0, "Дуэль закончилась вничью, ваш герой получaeт |cFFFFFF00" + I2S(xp) + " опыта|r и |cFFFFFF00" + I2S(gold) + " золота|r")
        endif
        AddHeroXP(hero1, xp, false)
        SetPlayerState(pw, PLAYER_STATE_RESOURCE_GOLD, GetPlayerState(pw, PLAYER_STATE_RESOURCE_GOLD) + gold)
        if GetLocalPlayer() == pd then
            DisplayTextToPlayer(pw, .0, .0, "Дуэль закончилась вничью, ваш герой получaeт |cFFFFFF00" + I2S(xp) + " опыта|r и |cFFFFFF00" + I2S(gold) + " золота|r")
        endif
        AddHeroXP(hero2, xp, false)
        SetPlayerState(pd, PLAYER_STATE_RESOURCE_GOLD, GetPlayerState(pd, PLAYER_STATE_RESOURCE_GOLD) + gold)
    endif
    DestroyTimer(t)
    FlushChildHashtable(udg_hash, ht)
endfunction

function Trig_Duel_Start_Fight_Actions
    rect rct = gg_rct_Hero_Arena
    integer h = GetHandleId(rct)
    integer counterduel = LoadInteger(udg_hash, h, $A)
    unit hero1 = udg_herounit[LoadInteger(udg_hash, h, counterduel)]
    unit hero2 = udg_herounit[LoadInteger(udg_hash, h, counterduel + 1)]
    timer t = CreateTimer()
    timerdialog td = CreateTimerDialog(t)
    integer ht = GetHandleId(t)
    timer t2
    integer h2
    SoundForPlayer(GetOwningPlayer(hero1), 4)
    SoundForPlayer(GetOwningPlayer(hero2), 4)
    TimerDialogSetTitle(td, "Дуэль:")
    TimerDialogDisplay(td, true)
    TimerDialogSetTitleColor(td, $FF, $E6, 80, 65)
    TimerDialogSetTimeColor(td, $FF, 0, 0, 20)
    SaveTimerDialogHandle(udg_hash, ht, 1, td)
    SaveTimerHandle(udg_hash, h, $D, t)
    SaveTimerDialogHandle(udg_hash, h, $E, td)
    if hero1 != null and hero2 != null then
        hero1 = udg_herounit[LoadInteger(udg_hash, h, counterduel)]
        hero2 = udg_herounit[LoadInteger(udg_hash, h, counterduel + 1)]
        PauseUnit(hero1, false)
        PauseUnit(hero2, false)
        IssueTargetOrderById(hero1, $D000F, hero2)
        IssueTargetOrderById(hero2, $D000F, hero1)
        t2 = CreateTimer()
        h2 = GetHandleId(t2)
        SaveUnitHandle(udg_hash, h2, 1, hero1)
        SaveUnitHandle(udg_hash, h2, 2, hero2)
        SaveInteger(udg_hash, h2, 3, h)
        TimerStart(t2, .5, true, function Trig_Duel_Checking_On_HighGround_Actions)
        TimerStart(t, 120., false, function Trig_Duel_Timer_Dialog_Destroy_Actions)
    endif
    DestroyTimer(GetExpiredTimer())
endfunction

function Trig_Duel_TextTag_Size_Increase_Actions
    timer ttxt = GetExpiredTimer()
    integer httxt = GetHandleId(ttxt)
    rect rct = gg_rct_Hero_Arena
    texttag txt = LoadTextTagHandle(udg_hash, httxt, 1)
    integer count = LoadInteger(udg_hash, httxt, 2)
    if count <= 2 then
        if count == 0 then
            SetTextTagText(txt, "2", .05)
        endif
        if count == 1 then
            SetTextTagText(txt, "1", .05)
        endif
        if count == 2 then
            SetTextTagText(txt, "FIGHT!", .05)
            SetTextTagPos(txt, GetRectCenterX(rct) - 80., GetRectCenterY(rct), .0)
        endif
        count = count + 1
        SaveInteger(udg_hash, httxt, 2, count)
    else
        DestroyTextTag(txt)
        DestroyTimer(ttxt)
        FlushChildHashtable(udg_hash, httxt)
    endif
endfunction

function Trig_Duel_Round_Actions
    rect rct = gg_rct_Hero_Arena
    real x = GetRectCenterX(rct)
    real y = GetRectCenterY(rct)
    integer h = GetHandleId(rct)
    integer counterduel = LoadInteger(udg_hash, h, $A)
    integer maxplayers = LoadInteger(udg_hash, h, $B)
    timer t = CreateTimer()
    integer number1
    integer number2
    unit hero1
    unit hero2
    integer i = 1
    real xc
    real yc
    texttag txt
    timer ttxt
    real perekluchatel = 0
    player p1
    player p2
    group gruppa
    if maxplayers >= counterduel + 1 then
        number1 = LoadInteger(udg_hash, h, counterduel)
        number2 = LoadInteger(udg_hash, h, counterduel + 1)
        hero1 = udg_herounit[number1]
        hero2 = udg_herounit[number2]
        SaveBoolean(udg_hash, h, $D, false)
        txt = CreateTextTag()
        ttxt = CreateTimer()
        SetTextTagText(txt, "3", .05)
        SetTextTagColor(txt, $FF, 0, 0, 0)
        SetTextTagPos(txt, x, y, .0)
        SetTextTagPermanent(txt, false)
        SetTextTagLifespan(txt, 1215752191.)
        SetTextTagFadepoint(txt, .0)
        SaveTextTagHandle(udg_hash, GetHandleId(ttxt), 1, txt)
        SaveInteger(udg_hash, GetHandleId(ttxt), 2, 0)
        TimerStart(ttxt, 1., true, function Trig_Duel_TextTag_Size_Increase_Actions)
        p1 = GetOwningPlayer(hero1)
        p2 = GetOwningPlayer(hero2)
        if IsPlayerInForce(GetLocalPlayer(), bj_FORCE_ALL_PLAYERS) then
            DisplayTextToPlayer(GetLocalPlayer(), 0, 0, "Дуэль №" + udg_ColorString[20] + I2S(R2I(counterduel / 2 + 1)) + "|r: " + udg_ColorString[GetPlayerId(p1) + 1] + GetPlayerName(p1) + "|r против " + udg_ColorString[GetPlayerId(p2) + 1] + GetPlayerName(p2) + "|r")
        endif
        ShowUnit(hero1, true)
        ShowUnit(hero2, true)
        SetUnitPosition(hero1, x + 500. * Cos(180. * bj_DEGTORAD), y)
        SetUnitPosition(hero2, x + 500. * Cos(.0 * bj_DEGTORAD), y)
        PauseUnit(hero1, true)
        PauseUnit(hero2, true)
        SetUnitFacing(hero1, .0)
        SetUnitFacing(hero2, 180.)
        SetUnitState(hero1, UNIT_STATE_LIFE, $540BE3FF)
        SetUnitState(hero1, UNIT_STATE_MANA, $540BE3FF)
        SetUnitState(hero2, UNIT_STATE_LIFE, $540BE3FF)
        SetUnitState(hero2, UNIT_STATE_MANA, $540BE3FF)
        if GetLocalPlayer() == GetOwningPlayer(hero1) then
            ClearSelection()
            SelectUnit(hero1, true)
            PanCameraToTimed(x, y, .0)
        endif
        if GetLocalPlayer() == GetOwningPlayer(hero2) then
            ClearSelection()
            SelectUnit(hero2, true)
            PanCameraToTimed(x, y, .0)
        endif
        gruppa = CreateGroup()
        GroupEnumUnitsInRect(gruppa, gg_rct_Hero_Arena, null)
        KillSummonsAndIllusions(gruppa)
        SetPlayerAllianceStateBJ(Player(number1 - 1), Player(number2 - 1), 0)
        SetPlayerAllianceStateBJ(Player(number2 - 1), Player(number1 - 1), 0)
        TimerStart(t, 4., false, function Trig_Duel_Start_Fight_Actions)
    else
        DisableTrigger(gg_trg_Hero_Death_On_Duel)
        if IsPlayerInForce(GetLocalPlayer(), bj_FORCE_ALL_PLAYERS) then
            DisplayTextToPlayer(GetLocalPlayer(), 0, 0, "Все дуэли завершены, спасибо героям за участие!!!")
        endif
        loop
            exitwhen i > 9
            hero1 = udg_herounit[i]
            if perekluchatel >= 0 then
                perekluchatel = -perekluchatel
                perekluchatel = perekluchatel - 50.
            else
                perekluchatel = -perekluchatel
                perekluchatel = perekluchatel + 50.
            endif
            xc = GetRectCenterX(gg_rct_Respawn_Heroes) + perekluchatel
            yc = GetRectCenterY(gg_rct_Respawn_Heroes)
            SetUnitPosition(hero1, xc, yc)
            SetUnitFacing(hero1, 270.)
            SetUnitState(hero1, UNIT_STATE_LIFE, $540BE3FF)
            SetUnitState(hero1, UNIT_STATE_MANA, $540BE3FF)
            ShowUnit(hero1, true)
            DestroyFogModifier(LoadFogModifierHandle(udg_hash, h, 20 + i))
            if GetLocalPlayer() == GetOwningPlayer(hero1) then
                ResetToGameCamera(.0)
                PanCameraToTimed(xc, yc, .0)
                ClearSelection()
                SelectUnit(hero1, true)
            endif
            i = i + 1
        endloop
        StartTimerBJ(udg_Timer_Nomera_Volni, false, 75.)
        CreateTimerDialogBJ(udg_Timer_Nomera_Volni, "Волна № |cFFFF0000" + (I2S(udg_Nomer_samoi_volni) + "|r"))
        udg_TimerDialog_Nomera_Volni = bj_lastCreatedTimerDialog
        TimerDialogSetTimeColorBJ(udg_TimerDialog_Nomera_Volni, 'd', 90., 30., 20.)
        udg_Is_Fast_Wave_Start_On_Off = true
        FlushChildHashtable(udg_hash, h)
        EnableTrigger(gg_trg_Hero_Dead)
    endif
endfunction
