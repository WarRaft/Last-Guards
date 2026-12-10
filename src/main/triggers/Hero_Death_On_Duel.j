trigger gg_trg_Hero_Death_On_Duel = null

function Trig_Hero_Death_On_Duel_2secwait_Actions
    rect rct = gg_rct_Hero_Arena
    integer h = GetHandleId(rct)
    timer t = GetExpiredTimer()
    integer ht = GetHandleId(t)
    integer counterduel = LoadInteger(udg_hash, h, $A)
    unit winner = LoadUnitHandle(udg_hash, ht, 1)
    unit defeater = LoadUnitHandle(udg_hash, ht, 2)
    unit hero1 = udg_herounit[LoadInteger(udg_hash, h, counterduel)]
    unit hero2 = udg_herounit[LoadInteger(udg_hash, h, counterduel + 1)]
    real x = GetRectCenterX(gg_rct_Respawn_Heroes)
    real y = GetRectCenterY(gg_rct_Respawn_Heroes)
    timer tdialog = LoadTimerHandle(udg_hash, h, $D)
    timerdialog td = LoadTimerDialogHandle(udg_hash, h, $E)
    group g = CreateGroup()
    SetUnitInvulnerable(hero1, false)
    SetUnitInvulnerable(hero2, false)
    ReviveHero(defeater, x, y, false)
    SetUnitPosition(winner, x, y)
    ShowUnit(hero1, false)
    ShowUnit(hero2, false)
    SetPlayerAllianceStateBJ(GetOwningPlayer(hero1), GetOwningPlayer(hero2), 3)
    SetPlayerAllianceStateBJ(GetOwningPlayer(hero2), GetOwningPlayer(hero1), 3)
    CinematicFadeBJ(0, 1.5, "ReplaceableTextures\\CameraMasks\\White_mask.blp", 0, 0, 0, 1)
    GroupEnumUnitsInRange(g, GetRectCenterX(gg_rct_Hero_Arena), GetRectCenterY(gg_rct_Hero_Arena), 1500., null)
    KillSummonsAndIllusions(g)
    counterduel = counterduel + 2
    SaveInteger(udg_hash, h, $A, counterduel)
    ExecuteFunc("Trig_Duel_Round_Actions")
    DestroyTimerDialog(td)
    DestroyTimer(tdialog)
    DestroyTimer(t)
    FlushChildHashtable(udg_hash, ht)
endfunction

function Trig_Hero_Death_On_Duel_Actions
    rect rct = gg_rct_Hero_Arena
    integer h = GetHandleId(rct)
    timer t = CreateTimer()
    integer ht = GetHandleId(t)
    player pw = GetOwningPlayer(GetKillingUnit())
    unit winner = udg_herounit[GetPlayerId(pw) + 1]
    player pd = GetOwningPlayer(GetDyingUnit())
    unit defeater = udg_herounit[GetPlayerId(pd) + 1]
    integer gold
    integer xp
    if pw != null then
        if LoadBoolean(udg_hash, h, $D) == false then
            SaveBoolean(udg_hash, h, $D, true)
            SetUnitInvulnerable(GetKillingUnit(), true)
            SaveUnitHandle(udg_hash, ht, 1, winner)
            SaveUnitHandle(udg_hash, ht, 2, defeater)
            CinematicFadeBJ(1, 2.5, "ReplaceableTextures\\CameraMasks\\White_mask.blp", 0, 0, 0, 1)
            TimerStart(t, 2.5, false, function Trig_Hero_Death_On_Duel_2secwait_Actions)
            if IsPlayerInForce(GetLocalPlayer(), bj_FORCE_ALL_PLAYERS) then
                DisplayTextToPlayer(GetLocalPlayer(), .0, .0, udg_ColorString[GetPlayerId(pw) + 1] + GetPlayerName(pw) + "|r Победил в дуэле " + udg_ColorString[GetPlayerId(pd) + 1] + GetPlayerName(pd) + "|r")
            endif
            gold = 300 + udg_Nomer_samoi_volni * 'd'
            xp = 600 + udg_Nomer_samoi_volni * $AF
            if GetLocalPlayer() == pw then
                DisplayTextToPlayer(pw, .0, .0, "За победу в дуэле ваш герой получает |cFFFFFF00" + I2S(xp) + " опыта|r и |cFFFFFF00" + I2S(gold) + " золота|r")
            endif
            AddHeroXP(winner, xp, true)
            SetPlayerState(pw, PLAYER_STATE_RESOURCE_GOLD, GetPlayerState(pw, PLAYER_STATE_RESOURCE_GOLD) + gold)
            gold = 'd' + udg_Nomer_samoi_volni * 60
            xp = $C8 + udg_Nomer_samoi_volni * 'x'
            if GetLocalPlayer() == pd then
                DisplayTextToPlayer(pw, .0, .0, "За участие в дуэле ваш герой получает |cFFFFFF00" + I2S(xp) + " опыта|r и |cFFFFFF00" + I2S(gold) + " золота|r")
            endif
            AddHeroXP(defeater, xp, false)
            SetPlayerState(pd, PLAYER_STATE_RESOURCE_GOLD, GetPlayerState(pd, PLAYER_STATE_RESOURCE_GOLD) + gold)
        endif
    endif
endfunction

function Trig_Hero_Death_On_Duel_Conditions returns boolean
    return (IsUnitType(GetDyingUnit(), UNIT_TYPE_HERO) and IsUnitIllusion(GetTriggerUnit()) == false and GetPlayerId(GetOwningPlayer(GetKillingUnit())) <= 8 and GetPlayerId(GetOwningPlayer(GetDyingUnit())) <= 8 and LoadInteger(udg_hash, GetHandleId(gg_rct_Hero_Arena), $A) > 0) != null
endfunction

function InitTrig_Hero_Death_On_Duel
    integer index = 0
    gg_trg_Hero_Death_On_Duel = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Hero_Death_On_Duel, Player(index), EVENT_PLAYER_UNIT_DEATH, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Hero_Death_On_Duel, Condition(function Trig_Hero_Death_On_Duel_Conditions))
    TriggerAddAction(gg_trg_Hero_Death_On_Duel, function Trig_Hero_Death_On_Duel_Actions)
endfunction
