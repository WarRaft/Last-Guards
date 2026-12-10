weathereffect udg_BossFightWeather2 = null
trigger gg_trg_Ice_Boss = null

function Trig_IceBoss_onbase_Actions
    timer tonbase = GetExpiredTimer()
    integer honbase = GetHandleId(tonbase)
    integer ishod = LoadInteger(udg_hash, honbase, 3)
    unit boss = LoadUnitHandle(udg_hash, honbase, 1)
    group gruppa = CreateGroup()
    unit Picked
    real xc = GetRectCenterX(gg_rct_Respawn_Heroes)
    real yc = GetRectCenterY(gg_rct_Respawn_Heroes)
    fogmodifier fm = LoadFogModifierHandle(udg_hash, honbase, 2)
    texttag txt
    real vel = .0221875
    real angle = 45. + GetRandomReal(.0, 90.)
    real xvel = vel * Cos(angle * bj_DEGTORAD)
    real yvel = vel * Sin(angle * bj_DEGTORAD)
    integer dead = 0
    real perekluchatel = .1
    ShowAndFlushAllPlayerDamage(false)
    GroupAddGroup(udg_Gruppa_HeroUnitov_Geroev, gruppa)
    CinematicModeExBJ(false, bj_FORCE_ALL_PLAYERS, bj_CINEMODE_INTERFACEFADE)
    CinematicFadeBJ(0, 5., "ReplaceableTextures\\CameraMasks\\White_mask.blp", 0, 0, 0, 0)
    loop
        Picked = FirstOfGroup(gruppa)
        exitwhen Picked == null
        if perekluchatel >= 0 then
            perekluchatel = -perekluchatel
            perekluchatel = perekluchatel - 50.
        else
            perekluchatel = -perekluchatel
            perekluchatel = perekluchatel + 50.
        endif
        xc = GetRectCenterX(gg_rct_Respawn_Heroes) + perekluchatel
        yc = GetRectCenterY(gg_rct_Respawn_Heroes)
        ReviveHero(Picked, xc, yc, true)
        SetUnitPosition(Picked, xc, yc)
        SetUnitFacing(Picked, 270.)
        SetUnitState(Picked, UNIT_STATE_LIFE, $540BE3FF)
        SetUnitState(Picked, UNIT_STATE_MANA, $540BE3FF)
        if ishod == 0 then
            txt = CreateTextTag()
            dead = LoadInteger(udg_hash, GetHandleId(Picked), 1)
            if dead == 1 then
                SetTextTagText(txt, "|cFFFFFF00+850|r", .035)
                AddHeroXP(Picked, $6A4, true)
                SetPlayerState(GetOwningPlayer(Picked), PLAYER_STATE_RESOURCE_GOLD, GetPlayerState(GetOwningPlayer(Picked), PLAYER_STATE_RESOURCE_GOLD) + 750)
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Items\\AIem\\AIemTarget.mdl", Picked, "overhead"))
                if GetLocalPlayer() == GetOwningPlayer(Picked) then
                    DisplayTextToPlayer(GetLocalPlayer(), 0, 0, "Вы получили " + udg_ColorString[23] + I2S(850) + " золота|r!!!")
                endif
            else
                SetTextTagText(txt, "|cFFFFFF00+2600|r", .045)
                AddHeroXP(Picked, 5500, true)
                SetPlayerState(GetOwningPlayer(Picked), PLAYER_STATE_RESOURCE_GOLD, GetPlayerState(GetOwningPlayer(Picked), PLAYER_STATE_RESOURCE_GOLD) + $708)
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Items\\AIem\\AIemTarget.mdl", Picked, "overhead"))
                if GetLocalPlayer() == GetOwningPlayer(Picked) then
                    DisplayTextToPlayer(GetLocalPlayer(), 0, 0, "Вы получили " + udg_ColorString[23] + I2S($A28) + " золота|r!!!")
                endif
            endif
            SetTextTagPos(txt, GetUnitX(Picked), GetUnitY(Picked), .0)
            SetTextTagColor(txt, 0, 0, 0, 50)
            SetTextTagVelocity(txt, xvel, yvel)
            SetTextTagPermanent(txt, false)
            SetTextTagLifespan(txt, 4.)
            SetTextTagFadepoint(txt, .0)
            txt = null
        endif
        if GetLocalPlayer() == GetOwningPlayer(Picked) then
            ResetToGameCamera(.0)
            if ishod == 1 then
                DisplayTextToPlayer(GetOwningPlayer(Picked), 0, 0, "|cFFFF0000ВЫ ПРОИГРАЛИ БИТВУ С БОССОМ!!!|r")
            else
                DisplayTextToPlayer(GetOwningPlayer(Picked), 0, 0, "|cFFFFFF00ВЫ ПОБЕДИЛИ В БИТВЕ С БОССОМ!!!|r")
            endif
            ResetToGameCamera(.0)
            PanCameraToTimed(xc, yc, .0)
            SelectUnit(Picked, true)
        endif
        GroupRemoveUnit(gruppa, Picked)
    endloop
    EnableTrigger(gg_trg_Hero_Dead)
    Picked = null
    GroupEnumUnitsInRect(gruppa, gg_rct_6, null)
    loop
        Picked = FirstOfGroup(gruppa)
        exitwhen Picked == null
        if GetUnitTypeId(Picked) != 'h00C' and GetUnitTypeId(Picked) != 'h00B' and GetUnitTypeId(Picked) != 'h00U' then
            RemoveUnit(Picked)
        endif
        GroupRemoveUnit(gruppa, Picked)
    endloop
    if TriggerEvaluate(gg_trg_GameEndWin) then
        TriggerExecute(gg_trg_GameEndWin)
    endif
    RemoveWeatherEffect(udg_BossFightWeather)
    udg_BossFightWeather = null
    FlushChildHashtable(udg_hash, GetHandleId(boss))
    RemoveUnit(boss)
    DestroyFogModifier(fm)
    DestroyGroup(gruppa)
    FlushChildHashtable(udg_hash, honbase)
    DestroyTimer(tonbase)
endfunction

function Trig_IceBoss_end_Actions
    timer tend = GetExpiredTimer()
    integer hend = GetHandleId(tend)
    unit boss = LoadUnitHandle(udg_hash, hend, 1)
    fogmodifier fm = CreateFogModifierRect(Player(0), FOG_OF_WAR_VISIBLE, gg_rct_6, true, true)
    integer lop = 0
    integer ishod = LoadInteger(udg_hash, hend, 2)
    timer tonbase = CreateTimer()
    integer honbase = GetHandleId(tonbase)
    group g = CreateGroup()
    unit Picked
    SaveUnitHandle(udg_hash, honbase, 1, boss)
    SaveFogModifierHandle(udg_hash, honbase, 2, fm)
    SaveInteger(udg_hash, honbase, 3, ishod)
    GroupEnumUnitsInRect(g, gg_rct_6, null)
    loop
        exitwhen lop > 9
        if GetLocalPlayer() == Player(lop) then
            CameraSetupApplyForceDuration(gg_cam_Camera_BossFightStart, true, .0)
            SetCameraRotateMode(GetRectCenterX(gg_rct_6), GetRectCenterY(gg_rct_6), bj_DEGTORAD * 360., 6.)
        endif
        lop = lop + 1
    endloop
    TimerStart(tonbase, 6., false, function Trig_IceBoss_onbase_Actions)
    if ishod == 1 then
        IssuePointOrderById(boss, $D0012, GetRectCenterX(gg_rct_6), GetRectCenterY(gg_rct_6))
    else
        loop
            Picked = FirstOfGroup(g)
            exitwhen Picked == null
            if GetOwningPlayer(Picked) == Player($B) then
                KillUnit(Picked)
            endif
            GroupRemoveUnit(g, Picked)
        endloop
    endif
    CinematicModeExBJ(true, bj_FORCE_ALL_PLAYERS, bj_CINEMODE_INTERFACEFADE)
    CinematicFadeBJ(1, 6., "ReplaceableTextures\\CameraMasks\\White_mask.blp", 0, 0, 0, 1)
    FlushChildHashtable(udg_hash, hend)
    DestroyTimer(tend)
    DestroyGroup(g)
endfunction

function Trig_IceBoss_ActionWithWait_Actions
    timer twact = GetExpiredTimer()
    integer hwact = GetHandleId(twact)
    unit boss = LoadUnitHandle(udg_hash, hwact, 1)
    IssueImmediateOrderById(boss, $D00FC)
    DestroyTimer(twact)
    FlushChildHashtable(udg_hash, hwact)
endfunction

function Trig_IceBoss_No_zaniat_Actions
    timer t = GetExpiredTimer()
    unit boss = LoadUnitHandle(udg_hash, GetHandleId(t), 1)
    boolean zaniat = LoadBoolean(udg_hash, GetHandleId(boss), $A)
    zaniat = false
    SaveBoolean(udg_hash, GetHandleId(boss), $A, zaniat)
    FlushChildHashtable(udg_hash, GetHandleId(t))
endfunction

function Trig_IceBoss_hpcheck_Actions
    real xc = GetRectCenterX(gg_rct_6)
    real yc = GetRectCenterY(gg_rct_6)
    timer thpcheck = GetExpiredTimer()
    integer hhpcheck = GetHandleId(thpcheck)
    unit boss = LoadUnitHandle(udg_hash, hhpcheck, 1)
    integer stage = LoadInteger(udg_hash, hhpcheck, 2)
    integer dammicheck = LoadInteger(udg_hash, hhpcheck, 4)
    real dx = GetUnitX(boss) - xc
    real dy = GetUnitY(boss) - yc
    timer twact = CreateTimer()
    integer hwact = GetHandleId(twact)
    timer taltars
    boolean zaniat = LoadBoolean(udg_hash, GetHandleId(boss), $A)
    integer cdwall = LoadInteger(udg_hash, GetHandleId(boss), 41)
    integer cdstorm = LoadInteger(udg_hash, GetHandleId(boss), 42)
    integer cdrain = LoadInteger(udg_hash, GetHandleId(boss), 43)
    integer cdpunishment = LoadInteger(udg_hash, GetHandleId(boss), 44)
    integer cdblink = LoadInteger(udg_hash, GetHandleId(boss), 45)
    group grp = CreateGroup()
    timer tcd
    group heroes = CreateGroup()
    unit Picked
    integer kolvo = 0
    integer random = GetRandomInt(1, 4)
    real dist
    timer tend
    integer hend
    integer ishod = 0
    integer itemrand = R2I($F + 5 * CountPlayersInForceBJ(udg_IGRAET))
    real itemx = GetRandomReal(-1350., 100.)
    real itemy = GetRandomReal(1900., 3450.)
    unit dammi
    group geroi = CreateGroup()
    if GetRandomInt(1, 'd') <= itemrand then
        CreatePotion(itemx, itemy, 3, 6)
    endif
    if (zaniat == false and stage == 0 and GetUnitState(boss, UNIT_STATE_LIFE) > 140000. and GetUnitState(boss, UNIT_STATE_LIFE) < 120000.) or (stage == 1 and GetUnitState(boss, UNIT_STATE_LIFE) > 100000. and GetUnitState(boss, UNIT_STATE_LIFE) < 75000.) or (stage == 2 and GetUnitState(boss, UNIT_STATE_LIFE) > 30000. and GetUnitState(boss, UNIT_STATE_LIFE) < 5000.) then
        stage = stage + 1
        zaniat = true
        SaveBoolean(udg_hash, GetHandleId(boss), $A, zaniat)
        SaveInteger(udg_hash, hhpcheck, 2, stage)
        SaveUnitHandle(udg_hash, hwact, 1, boss)
        if SquareRoot(dx * dx + dy * dy) > 500 then
            IssuePointOrderById(boss, $D0012, xc + GetRandomReal(-250., 250.), yc + GetRandomReal(-250., 250.))
            SetUnitPathing(boss, false)
            TimerStart(twact, 4., false, function Trig_IceBoss_ActionWithWait_Actions)
        else
            TimerStart(twact, .25, false, function Trig_IceBoss_ActionWithWait_Actions)
        endif
    endif
    if cdwall > 0 then
        SaveInteger(udg_hash, GetHandleId(boss), 41, cdwall - 1)
    endif
    if cdstorm > 0 then
        SaveInteger(udg_hash, GetHandleId(boss), 42, cdstorm - 1)
    endif
    if cdrain > 0 then
        SaveInteger(udg_hash, GetHandleId(boss), 43, cdrain - 1)
    endif
    if cdpunishment > 0 then
        SaveInteger(udg_hash, GetHandleId(boss), 44, cdpunishment - 1)
    endif
    if cdblink > 0 then
        SaveInteger(udg_hash, GetHandleId(boss), 45, cdblink - 1)
    endif
    GroupAddGroup(udg_Gruppa_HeroUnitov_Geroev, geroi)
    GroupAddGroup(udg_Gruppa_HeroUnitov_Geroev, grp)
    loop
        Picked = FirstOfGroup(grp)
        exitwhen Picked == null
        if IsUnitType(Picked, UNIT_TYPE_HERO) and Picked != boss and GetUnitState(Picked, UNIT_STATE_LIFE) > .405 then
            GroupAddUnit(heroes, Picked)
        endif
        GroupRemoveUnit(grp, Picked)
    endloop
    FilterMostNearUnit(heroes, boss)
    Picked = null
    AddSpecialEffectTarget("Objects\\Spawnmodels\\Human\\HumanBlood\\HumanBloodSorceress.mdl", udg_Unit_FilterMostNearUnit, "chest")
    dammicheck = dammicheck + 1
    if dammicheck == 8 or dammicheck == 16 then
        dammi = CreateUnit(Player($B), 'h00U', GetUnitX(boss), GetUnitY(boss), .0)
        UnitApplyTimedLife(dammi, 'BTLF', 7.)
        UnitAddAbility(dammi, 'A04H')
        IssuePointOrderById(dammi, $D0079, GetUnitX(udg_Unit_FilterMostNearUnit), GetUnitY(udg_Unit_FilterMostNearUnit))
    endif
    if dammicheck == 18 then
        dammicheck = 0
    endif
    SaveInteger(udg_hash, hhpcheck, 4, dammicheck)
    if zaniat == false then
        if random == 1 and cdwall <= 0 and udg_Unit_FilterMostNearUnit != null then
            IssuePointOrderById(boss, $D027A, GetUnitX(udg_Unit_FilterMostNearUnit), GetUnitY(udg_Unit_FilterMostNearUnit))
            SaveInteger(udg_hash, GetHandleId(boss), 41, 16)
        endif
        if random == 2 and SquareRoot(dx * dx + dy * dy) < 700 and cdstorm <= 0 then
            IssueImmediateOrderById(boss, $D0278)
            SaveInteger(udg_hash, GetHandleId(boss), 42, 19)
            zaniat = true
            tcd = CreateTimer()
            SaveBoolean(udg_hash, GetHandleId(boss), $A, zaniat)
            SaveInteger(udg_hash, GetHandleId(boss), $C, 20)
            SaveUnitHandle(udg_hash, GetHandleId(tcd), 1, boss)
            TimerStart(tcd, 3.5, false, function Trig_IceBoss_No_zaniat_Actions)
            tcd = null
        endif
        if random == 3 and SquareRoot(dx * dx + dy * dy) < 700 and cdrain <= 0 then
            IssuePointOrderById(boss, $D010D, GetUnitX(boss) + $A * Cos(GetUnitFacing(boss) * bj_DEGTORAD), GetUnitY(boss) + $A * Sin(GetUnitFacing(boss) * bj_DEGTORAD))
            zaniat = true
            SaveInteger(udg_hash, GetHandleId(boss), 43, 22)
            tcd = CreateTimer()
            SaveBoolean(udg_hash, GetHandleId(boss), $A, zaniat)
            SaveInteger(udg_hash, GetHandleId(boss), $C, 20)
            SaveUnitHandle(udg_hash, GetHandleId(tcd), 1, boss)
            TimerStart(tcd, 6., false, function Trig_IceBoss_No_zaniat_Actions)
        endif
        if random == 4 and cdpunishment <= 0 and udg_Unit_FilterMostNearUnit != null then
            TransmissionFromUnitWithNameBJ(bj_FORCE_ALL_PLAYERS, boss, "FrostLich the Freezing in Ice", gg_snd_HeroLichYesAttack1, udg_ColorString[GetPlayerId(GetOwningPlayer(udg_Unit_FilterMostNearUnit)) + 1] + GetPlayerName(GetOwningPlayer(udg_Unit_FilterMostNearUnit)) + "|r, |cFFAFE6FFПочувствуй Зов Могилы!!!...|r", 0, 2.2, false)
            SaveInteger(udg_hash, GetHandleId(boss), 44, $C)
            IssueTargetOrderById(boss, $D00DD, udg_Unit_FilterMostNearUnit)
        endif
    endif
    if cdblink <= 0 and zaniat == false then
        dist = GetRandomReal(-800., -400.)
        SaveInteger(udg_hash, GetHandleId(boss), 45, 25)
        IssuePointOrderById(boss, $D022D, GetUnitX(boss) + dist * Cos(bj_RADTODEG * Atan2(dx, dy) * bj_DEGTORAD), GetUnitY(boss) + dist * Sin(bj_RADTODEG * Atan2(dx, dy) * bj_DEGTORAD))
        DestroyEffect(AddSpecialEffectTarget("war3mapImported\\Shiva'sWrath.mdl", boss, "origin"))
    endif
    if SquareRoot(dx * dx + dy * dy) > $4B0 and zaniat == false then
        SetUnitPosition(boss, xc, yc)
    endif
    GroupClear(heroes)
    if GetUnitState(boss, UNIT_STATE_LIFE) < .405 then
        tend = CreateTimer()
        hend = GetHandleId(tend)
        SaveInteger(udg_hash, hend, 2, ishod)
        SaveUnitHandle(udg_hash, hend, 1, boss)
        TimerStart(tend, 3., false, function Trig_IceBoss_end_Actions)
        taltars = LoadTimerHandle(udg_hash, hhpcheck, 3)
        FlushChildHashtable(udg_hash, GetHandleId(taltars))
        DestroyTimer(taltars)
        GroupEnumUnitsInRect(heroes, gg_rct_6, null)
        DestroyTimer(thpcheck)
        tend = null
        FlushChildHashtable(udg_hash, hhpcheck)
    endif
    GroupClear(heroes)
    loop
        Picked = FirstOfGroup(geroi)
        exitwhen Picked == null
        if GetUnitState(Picked, UNIT_STATE_LIFE) < .405 then
            kolvo = kolvo + 1
            SaveInteger(udg_hash, GetHandleId(Picked), 1, 1)
        endif
        GroupRemoveUnit(geroi, Picked)
    endloop
    if kolvo >= CountUnitsInGroup(udg_Gruppa_HeroUnitov_Geroev) then
        tend = CreateTimer()
        hend = GetHandleId(tend)
        SaveInteger(udg_hash, hend, 2, ishod + 1)
        SaveUnitHandle(udg_hash, hend, 1, boss)
        taltars = LoadTimerHandle(udg_hash, hhpcheck, 3)
        FlushChildHashtable(udg_hash, GetHandleId(taltars))
        DestroyTimer(taltars)
        TimerStart(tend, 3., false, function Trig_IceBoss_end_Actions)
        DestroyTimer(thpcheck)
        FlushChildHashtable(udg_hash, hhpcheck)
    endif
    GroupClear(grp)
    DestroyGroup(grp)
    GroupClear(heroes)
    DestroyGroup(heroes)
    GroupClear(geroi)
    DestroyGroup(geroi)
endfunction

function Trig_IceBoss_frasa_Actions
    timer tfrasa = GetExpiredTimer()
    integer hfrasa = GetHandleId(tfrasa)
    unit boss = LoadUnitHandle(udg_hash, hfrasa, 1)
    integer random = GetRandomInt(1, 3)
    if GetUnitState(boss, UNIT_STATE_LIFE) > .405 then
        if random == 1 then
            TransmissionFromUnitWithNameBJ(bj_FORCE_ALL_PLAYERS, boss, "FrostLich the Freezing in Ice", gg_snd_HeroLichReady1, "|cFFAFE6FFДревнее Зло... Непобедимо!!!|r", 0, 4.37, false)
        endif
        if random == 2 then
            TransmissionFromUnitWithNameBJ(bj_FORCE_ALL_PLAYERS, boss, "FrostLich the Freezing in Ice", gg_snd_HeroLichYesAttack2, "|cFFAFE6FFВо Славу Тьмы!!!..|r", 0, 2.7, false)
        endif
        if random == 3 then
            TransmissionFromUnitWithNameBJ(bj_FORCE_ALL_PLAYERS, boss, "FrostLich the Freezing in Ice", gg_snd_HeroLichYesAttack3, "|cFFAFE6FFИх Ждет Смерть!!!...|r", 0, 2.4, false)
        endif
    else
        FlushChildHashtable(udg_hash, hfrasa)
        DestroyTimer(tfrasa)
    endif
endfunction

function Trig_IceBoss_5sec_Actions
    timer t5sec = GetExpiredTimer()
    integer h5sec = GetHandleId(t5sec)
    unit boss = LoadUnitHandle(udg_hash, h5sec, 1)
    group gruppa = CreateGroup()
    unit Picked
    timer tfrasa = CreateTimer()
    integer hfrasa = GetHandleId(tfrasa)
    timer thpcheck = CreateTimer()
    integer hhpcheck = GetHandleId(thpcheck)
    integer stage = 0
    timer taltars = CreateTimer()
    boolean zaniat = false
    GroupAddGroup(udg_Gruppa_HeroUnitov_Geroev, gruppa)
    CinematicModeExBJ(false, bj_FORCE_ALL_PLAYERS, bj_CINEMODE_INTERFACEFADE)
    loop
        Picked = FirstOfGroup(gruppa)
        exitwhen Picked == null
        PauseUnit(Picked, false)
        IssueTargetOrderById(Picked, $D000F, boss)
        if GetLocalPlayer() == GetOwningPlayer(Picked) then
            ClearSelection()
            SelectUnit(Picked, true)
            ResetToGameCamera(.0)
            PanCameraToTimed(GetRectCenterX(gg_rct_6), GetRectCenterY(gg_rct_6), .0)
        endif
        GroupRemoveUnit(gruppa, Picked)
    endloop
    PauseUnit(boss, false)
    IssuePointOrderById(boss, $D0012, GetRectCenterX(gg_rct_6), GetRectCenterY(gg_rct_6))
    SaveUnitHandle(udg_hash, hfrasa, 1, boss)
    TimerStart(tfrasa, 13., true, function Trig_IceBoss_frasa_Actions)
    SaveUnitHandle(udg_hash, hhpcheck, 1, boss)
    SaveInteger(udg_hash, hhpcheck, 2, stage)
    SaveTimerHandle(udg_hash, hhpcheck, 3, taltars)
    SaveBoolean(udg_hash, GetHandleId(boss), $A, zaniat)
    SaveInteger(udg_hash, GetHandleId(boss), 41, 0)
    SaveInteger(udg_hash, GetHandleId(boss), 42, 0)
    SaveInteger(udg_hash, GetHandleId(boss), 43, 0)
    SaveInteger(udg_hash, GetHandleId(boss), 44, 0)
    SaveInteger(udg_hash, GetHandleId(boss), 45, 20)
    SaveInteger(udg_hash, hhpcheck, 4, 0)
    TimerStart(thpcheck, 1., true, function Trig_IceBoss_hpcheck_Actions)
    DestroyTimer(t5sec)
    FlushChildHashtable(udg_hash, h5sec)
    GroupClear(gruppa)
    DestroyGroup(gruppa)
endfunction

function Trig_IceBoss_3sec_Actions
    timer t3sec = GetExpiredTimer()
    integer h3sec = GetHandleId(t3sec)
    timer t5sec = CreateTimer()
    integer h5sec = GetHandleId(t5sec)
    unit boss = LoadUnitHandle(udg_hash, h3sec, 1)
    SaveUnitHandle(udg_hash, h5sec, 1, boss)
    TimerStart(t5sec, 5., false, function Trig_IceBoss_5sec_Actions)
    ForceCinematicSubtitles(true)
    TransmissionFromUnitWithNameBJ(bj_FORCE_ALL_PLAYERS, boss, "FrostLich the Freezing in Ice", gg_snd_HeroLichReady1, "|cFFAFE6FFДревнее Зло... Непобедимо!!!|r", 0, 4.75, false)
    DestroyTimer(t3sec)
    FlushChildHashtable(udg_hash, h3sec)
endfunction

function Trig_IceBoss_Actions
    real xc = GetRectCenterX(gg_rct_6)
    real yc = GetRectCenterY(gg_rct_6)
    real xp = xc - 1216.
    real yp = yc + 1088.
    integer random
    integer end = 1
    group gruppa = CreateGroup()
    unit Picked
    real dist = -350
    unit boss = CreateUnit(Player($B), 'N000', xc - 500, yc, .0)
    timer t3sec = CreateTimer()
    integer h3sec = GetHandleId(t3sec)
    udg_BossFightWeather = AddWeatherEffect(gg_rct_6, 'SNhs')
    udg_BossFightWeather2 = AddWeatherEffect(gg_rct_6, 'FDbh')
    EnableWeatherEffect(udg_BossFightWeather, true)
    EnableWeatherEffect(udg_BossFightWeather2, true)
    DisableTrigger(gg_trg_Hero_Dead)
    EnableTrigger(gg_trg_Ice_Wall)
    EnableTrigger(gg_trg_Ice_Storm)
    EnableTrigger(gg_trg_Ice_Rain)
    EnableTrigger(gg_trg_Ice_Restoration)
    EnableTrigger(gg_trg_Cold_Punishment)
    GroupAddGroup(udg_Gruppa_HeroUnitov_Geroev, gruppa)
    SetAttackSpeedAbilityLevel(boss, 20 * CountPlayersInForceBJ(udg_IGRAET))
    SetAttackAbilityLevel(boss, 'd' * CountPlayersInForceBJ(udg_IGRAET))
    SetArmorAbilityLevel(boss, $A * CountPlayersInForceBJ(udg_IGRAET))
    CinematicModeExBJ(true, bj_FORCE_ALL_PLAYERS, bj_CINEMODE_INTERFACEFADE)
    CinematicFadeBJ(1, .0, "ReplaceableTextures\\CameraMasks\\White_mask.blp", 0, 0, 0, 1)
    CinematicFadeBJ(0, 8.25, "ReplaceableTextures\\CameraMasks\\White_mask.blp", 0, 0, 0, 1)
    loop
        Picked = FirstOfGroup(gruppa)
        exitwhen Picked == null
        SetUnitPosition(Picked, xc + 500, yc + dist)
        SetUnitFacing(Picked, bj_RADTODEG * Atan2(yc - GetUnitY(Picked), xc - GetUnitX(Picked)))
        PauseUnit(Picked, true)
        ClearSelection()
        dist = dist + 'd'
        if GetLocalPlayer() == GetOwningPlayer(Picked) then
            CameraSetupApplyForceDuration(gg_cam_Camera_BossFightStart, true, .0)
        endif
        GroupRemoveUnit(gruppa, Picked)
    endloop
    SetHeroLevel(boss, 50, false)
    UnitAddAbility(boss, 'A00K')
    UnitAddAbility(boss, 'A03K')
    UnitAddAbility(boss, 'A03P')
    UnitAddAbility(boss, 'A043')
    UnitAddAbility(boss, 'A04B')
    UnitAddAbility(boss, 'A04D')
    PauseUnit(boss, true)
    SaveUnitHandle(udg_hash, h3sec, 1, boss)
    TimerStart(t3sec, 3., false, function Trig_IceBoss_3sec_Actions)
    ShowAndFlushAllPlayerDamage(true)
    TimerStart(udg_TimerShowAndFlushAllPlayerDmg, 10000., false, null)
    loop
        exitwhen end > 16
        yp = yp - $80
        bj_forLoopAIndex = 1
        loop
            exitwhen bj_forLoopAIndex > 20
            random = GetRandomInt(1, $A)
            if random >= 1 and random <= 3 then
                SetTerrainType(xp, yp, 'Idki', -1, 2, 1)
            else
                if random >= 4 and random <= 7 then
                    SetTerrainType(xp, yp, 'Iice', -1, 2, 1)
                else
                    SetTerrainType(xp, yp, 'Nice', -1, 2, 1)
                endif
            endif
            xp = xp + $80
            bj_forLoopAIndex = bj_forLoopAIndex + 1
        endloop
        end = end + 1
        xp = xc - 1216.
    endloop
    GroupClear(gruppa)
    DestroyGroup(gruppa)
endfunction

function InitTrig_Ice_Boss
    gg_trg_Ice_Boss = CreateTrigger()
    TriggerAddAction(gg_trg_Ice_Boss, function Trig_IceBoss_Actions)
endfunction
