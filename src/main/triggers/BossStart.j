trigger gg_trg_BossStart = null

function Trig_BossStart_onbase_Actions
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
                SetTextTagText(txt, "|cFFFFFF00+500|r", .035)
                AddHeroXP(Picked, $3E8, true)
                SetPlayerState(GetOwningPlayer(Picked), PLAYER_STATE_RESOURCE_GOLD, GetPlayerState(GetOwningPlayer(Picked), PLAYER_STATE_RESOURCE_GOLD) + 500)
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Items\\AIem\\AIemTarget.mdl", Picked, "overhead"))
                if GetLocalPlayer() == GetOwningPlayer(Picked) then
                    DisplayTextToPlayer(GetLocalPlayer(), 0, 0, "Вы получили " + udg_ColorString[23] + I2S(500) + " золота|r!!!")
                endif
            else
                SetTextTagText(txt, "|cFFFFFF00+1200|r", .045)
                AddHeroXP(Picked, $BB8, true)
                SetPlayerState(GetOwningPlayer(Picked), PLAYER_STATE_RESOURCE_GOLD, GetPlayerState(GetOwningPlayer(Picked), PLAYER_STATE_RESOURCE_GOLD) + $4B0)
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Items\\AIem\\AIemTarget.mdl", Picked, "overhead"))
                if GetLocalPlayer() == GetOwningPlayer(Picked) then
                    DisplayTextToPlayer(GetLocalPlayer(), 0, 0, "Вы получили " + udg_ColorString[23] + I2S($4B0) + " золота|r!!!")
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
    DisableTrigger(gg_trg_FlameSpells)
    DisableTrigger(gg_trg_Upgrade_Summons)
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
    StartTimerBJ(udg_Timer_Nomera_Volni, false, 75.)
    CreateTimerDialogBJ(udg_Timer_Nomera_Volni, "Волна № |cFFFF0000" + (I2S(udg_Nomer_samoi_volni) + "|r"))
    udg_TimerDialog_Nomera_Volni = bj_lastCreatedTimerDialog
    TimerDialogSetTimeColorBJ(udg_TimerDialog_Nomera_Volni, 'd', 90., 30., 20.)
    udg_Is_Fast_Wave_Start_On_Off = true
    RemoveWeatherEffect(udg_BossFightWeather)
    udg_BossFightWeather = null
    FlushChildHashtable(udg_hash, GetHandleId(boss))
    RemoveUnit(boss)
    DestroyFogModifier(fm)
    DestroyGroup(gruppa)
    FlushChildHashtable(udg_hash, honbase)
    DestroyTimer(tonbase)
endfunction

function Trig_BossStart_end_Actions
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
    TimerStart(tonbase, 6., false, function Trig_BossStart_onbase_Actions)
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

function Trig_BossStart_altars_periodic_Actions
    timer taltarsper = GetExpiredTimer()
    integer haltarsper = GetHandleId(taltarsper)
    real x = GetRectCenterX(gg_rct_6) + GetRandomReal(-1000., 1000.)
    real y = GetRectCenterY(gg_rct_6) + GetRandomReal(-800., 800.)
    integer number = LoadInteger(udg_hash, haltarsper, 5)
    integer end = LoadInteger(udg_hash, haltarsper, 6)
    unit altar = LoadUnitHandle(udg_hash, haltarsper, number)
    integer lop = 0
    effect ef
    number = number + 1
    if number >= 5 then
        number = 1
    endif
    SaveInteger(udg_hash, haltarsper, 5, number)
    if GetUnitState(altar, UNIT_STATE_LIFE) > .405 then
        IssuePointOrderById(altar, $D0208, x, y)
        DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Other\\Doom\\DoomDeath.mdl", GetUnitX(altar), GetUnitY(altar)))
        DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Human\\MarkOfChaos\\MarkOfChaosTarget.mdl", GetUnitX(altar), GetUnitY(altar)))
    else
        ef = LoadEffectHandle(udg_hash, GetHandleId(altar), 1)
        DestroyEffect(ef)
        FlushChildHashtable(udg_hash, GetHandleId(altar))
    endif
    altar = null
    end = end - 1
    SaveInteger(udg_hash, haltarsper, 6, end)
    if end <= 0 then
        loop
            lop = lop + 1
            exitwhen lop > 4
            altar = LoadUnitHandle(udg_hash, haltarsper, lop)
            KillUnit(altar)
            altar = null
            FlushChildHashtable(udg_hash, GetHandleId(altar))
        endloop
        DestroyTimer(taltarsper)
        FlushChildHashtable(udg_hash, haltarsper)
    endif
endfunction

function Trig_BossStart_altars_Actions
    real xc = GetRectCenterX(gg_rct_6)
    real yc = GetRectCenterY(gg_rct_6)
    unit Picked
    integer number = 0
    integer end = 40
    integer lop = 0
    real angle = 45.
    timer taltarsper = CreateTimer()
    integer haltarsper = GetHandleId(taltarsper)
    effect ef
    loop
        exitwhen lop > 3
        lop = lop + 1
        Picked = CreateUnit(Player($B), 'n00Q', xc + $41A * Cos(angle * bj_DEGTORAD), yc + $41A * Sin(angle * bj_DEGTORAD), angle + $87)
        UnitApplyTimedLife(Picked, 'BTLF', 60.01)
        SaveUnitHandle(udg_hash, haltarsper, lop, Picked)
        ef = AddSpecialEffectTarget("Environment\\LargeBuildingFire\\LargeBuildingFire1.mdl", Picked, "origin")
        SaveEffectHandle(udg_hash, GetHandleId(Picked), 1, ef)
        angle = angle + 90.
        Picked = null
        ef = null
    endloop
    SaveInteger(udg_hash, haltarsper, 5, number)
    SaveInteger(udg_hash, haltarsper, 6, end)
    TimerStart(taltarsper, 1.5, true, function Trig_BossStart_altars_periodic_Actions)
endfunction

function Trig_BossStart_hprestore_Actions
    timer thprestore = GetExpiredTimer()
    integer hhprestore = GetHandleId(thprestore)
    unit boss = LoadUnitHandle(udg_hash, hhprestore, 1)
    integer lop = 0
    unit array u
    lightning l
    integer schetchik = 0
    integer end = LoadInteger(udg_hash, hhprestore, $A)
    texttag txt
    integer endtxt = end - end / 5 * 5
    boolean zaniat = LoadBoolean(udg_hash, GetHandleId(boss), $A)
    effect ef
    real angle
    real hpforsolo = GetUnitState(boss, UNIT_STATE_MAX_LIFE) / $BB8
    integer hpforall = R2I(GetUnitState(boss, UNIT_STATE_MAX_LIFE) / $A)
    if endtxt < 0 then
        endtxt = endtxt + 5
    endif
    end = end + 1
    SaveInteger(udg_hash, hhprestore, $A, end)
    if endtxt == 0 then
        txt = CreateTextTag()
        angle = GetRandomReal(.0, 360.)
        SetTextTagText(txt, "|cFFFF0000" + I2S(20 - end / 5) + "|r", .055)
        SetTextTagPos(txt, GetUnitX(boss), GetUnitY(boss), .0)
        SetTextTagPermanent(txt, false)
        SetTextTagColor(txt, 0, 0, 0, $C8)
        SetTextTagVelocity(txt, .0501875 * Cos(angle * bj_DEGTORAD), .0501875 * Cos(angle * bj_DEGTORAD))
        SetTextTagLifespan(txt, 3.5)
        SetTextTagFadepoint(txt, .0)
        txt = null
    endif
    loop
        exitwhen lop > 4
        lop = lop + 1
        u[lop] = LoadUnitHandle(udg_hash, hhprestore, 1 + lop)
        l = LoadLightningHandle(udg_hash, GetHandleId(u[lop]), 1 + lop)
        if GetUnitState(u[lop], UNIT_STATE_LIFE) > .405 and end < 'd' then
            schetchik = schetchik + 1
            MoveLightningEx(l, true, GetUnitX(boss), GetUnitY(boss), 100., GetUnitX(u[lop]), GetUnitY(u[lop]), 5.)
            DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Other\\Doom\\DoomTarget.mdl", GetUnitX(u[lop]), GetUnitY(u[lop])))
        else
            if end >= 'd' then
                KillUnit(u[lop])
            endif
            DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Human\\MarkOfChaos\\MarkOfChaosTarget.mdl", GetUnitX(u[lop]), GetUnitY(u[lop])))
            DestroyLightning(l)
            FlushChildHashtable(udg_hash, GetHandleId(u[lop]))
            u[lop] = null
            l = null
        endif
    endloop
    if schetchik <= 0 or end >= 'd' then
        if end >= 'd' then
            SetUnitState(boss, UNIT_STATE_LIFE, GetUnitState(boss, UNIT_STATE_LIFE) + hpforall)
            txt = CreateTextTag()
            SetTextTagText(txt, "|cFFFF0000 +" + I2S(hpforall) + "!|r", .055)
            SetTextTagPos(txt, GetUnitX(boss), GetUnitY(boss), .0)
            SetTextTagPermanent(txt, false)
            SetTextTagColor(txt, 0, 0, 0, $C8)
            SetTextTagVelocity(txt, .0101875 * Cos(GetRandomReal(.0, 360.) * bj_DEGTORAD), .0301875 * Sin(GetRandomReal(.0, 360.) * bj_DEGTORAD))
            SetTextTagLifespan(txt, 3.5)
            SetTextTagFadepoint(txt, .0)
        endif
        DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Human\\MarkOfChaos\\MarkOfChaosTarget.mdl", GetUnitX(boss), GetUnitY(boss)))
        DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Other\\Doom\\DoomDeath.mdl", GetUnitX(boss), GetUnitY(boss)))
        UnitRemoveAbility(boss, 'Avul')
        ef = LoadEffectHandle(udg_hash, GetHandleId(boss), $F)
        DestroyEffect(ef)
        DestroyTimer(thprestore)
        FlushChildHashtable(udg_hash, hhprestore)
        PauseUnit(boss, false)
        SetUnitAnimation(boss, "stand")
        zaniat = false
        SaveBoolean(udg_hash, GetHandleId(boss), $A, zaniat)
    else
        SetUnitState(boss, UNIT_STATE_LIFE, GetUnitState(boss, UNIT_STATE_LIFE) + schetchik * hpforsolo)
    endif
endfunction

function Trig_BossStart_ActionWithWait_Actions
    timer twact = GetExpiredTimer()
    integer hwact = GetHandleId(twact)
    unit boss = LoadUnitHandle(udg_hash, hwact, 1)
    effect ef = LoadEffectHandle(udg_hash, hwact, 2)
    integer lop = 0
    real xboss = GetUnitX(boss)
    real yboss = GetUnitY(boss)
    real angle = 0
    unit array u
    timer thprestore = CreateTimer()
    integer hhprestore = GetHandleId(thprestore)
    integer end = 0
    TimerStart(thprestore, .2, true, function Trig_BossStart_hprestore_Actions)
    PauseUnit(boss, true)
    SetUnitPathing(boss, true)
    SetUnitAnimationByIndex(boss, 7)
    SaveUnitHandle(udg_hash, hhprestore, 1, boss)
    SaveInteger(udg_hash, hhprestore, $A, end)
    loop
        exitwhen lop > 4
        lop = lop + 1
        u[lop] = CreateUnit(Player($B), 'n00L', xboss + 500 * Cos(angle * bj_DEGTORAD), yboss + 500 * Sin(angle * bj_DEGTORAD), angle + $B4)
        DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Human\\MarkOfChaos\\MarkOfChaosTarget.mdl", xboss + 500 * Cos(angle * bj_DEGTORAD), yboss + 500 * Sin(angle * bj_DEGTORAD)))
        UnitApplyTimedLife(u[lop], 'BTLF', 20.)
        UnitAddAbility(u[lop], 'Abun')
        UnitAddType(u[lop], UNIT_TYPE_PEON)
        PauseUnit(u[lop], true)
        SetUnitAnimationByIndex(u[lop], 2)
        SetUnitMoveSpeed(u[lop], 0)
        bj_lastCreatedLightning = AddLightningEx("AFOD", true, xboss, yboss, 100., GetUnitX(u[lop]), GetUnitY(u[lop]), 5.)
        SaveUnitHandle(udg_hash, hhprestore, 1 + lop, u[lop])
        SaveLightningHandle(udg_hash, GetHandleId(u[lop]), 1 + lop, bj_lastCreatedLightning)
        angle = angle + 72
        u[lop] = null
    endloop
    DestroyTimer(twact)
    FlushChildHashtable(udg_hash, hwact)
    DestroyEffect(ef)
endfunction

function Trig_BossStart_golems_Actions
    timer tgol = GetExpiredTimer()
    unit boss = LoadUnitHandle(udg_hash, GetHandleId(tgol), 1)
    boolean zaniat = LoadBoolean(udg_hash, GetHandleId(boss), $A)
    zaniat = false
    SaveBoolean(udg_hash, GetHandleId(boss), $A, zaniat)
    FlushChildHashtable(udg_hash, GetHandleId(tgol))
endfunction

function Trig_BossStart_hpcheck_Actions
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
    integer cdgol = LoadInteger(udg_hash, GetHandleId(boss), $C)
    group grp = CreateGroup()
    timer tgol
    group heroes = CreateGroup()
    group heroes2
    unit targethero
    group heroes2dummi
    unit Picked
    integer kolvo = 0
    integer random = GetRandomInt(1, 4)
    timer tend
    integer hend
    integer ishod = 0
    effect ef
    integer itemrand = R2I($F + 5 * CountPlayersInForceBJ(udg_IGRAET))
    real itemx = GetRandomReal(-1350., 100.)
    real itemy = GetRandomReal(1900., 3450.)
    unit dammi
    group geroi = CreateGroup()
    real maxhp = GetUnitState(boss, UNIT_STATE_MAX_LIFE)
    if GetRandomInt(1, 'd') <= itemrand then
        CreatePotion(itemx, itemy, 3, 6)
    endif
    if (zaniat == false and stage == 0 and GetUnitState(boss, UNIT_STATE_LIFE) > maxhp * .566 and GetUnitState(boss, UNIT_STATE_LIFE) < maxhp * .733) or (stage == 1 and GetUnitState(boss, UNIT_STATE_LIFE) > maxhp * .3 and GetUnitState(boss, UNIT_STATE_LIFE) < maxhp * .466) or (stage == 2 and GetUnitState(boss, UNIT_STATE_LIFE) > maxhp * .03 and GetUnitState(boss, UNIT_STATE_LIFE) < maxhp * .2) then
        stage = stage + 1
        zaniat = true
        SaveBoolean(udg_hash, GetHandleId(boss), $A, zaniat)
        SaveInteger(udg_hash, hhpcheck, 2, stage)
        SaveUnitHandle(udg_hash, hwact, 1, boss)
        if SquareRoot(dx * dx + dy * dy) > 500 then
            IssuePointOrderById(boss, $D0012, xc + GetRandomReal(-250., 250.), yc + GetRandomReal(-250., 250.))
            SetUnitPathing(boss, false)
            TimerStart(twact, 4., false, function Trig_BossStart_ActionWithWait_Actions)
        else
            TimerStart(twact, .25, false, function Trig_BossStart_ActionWithWait_Actions)
        endif
        UnitAddAbility(boss, 'Avul')
        ef = AddSpecialEffectTarget("Abilities\\Spells\\Other\\ImmolationRed\\ImmolationRedTarget.mdl", boss, "chest")
        SaveEffectHandle(udg_hash, GetHandleId(boss), $F, ef)
    endif
    if cdgol > 0 then
        SaveInteger(udg_hash, GetHandleId(boss), $C, cdgol - 1)
    endif
    GroupAddGroup(udg_Gruppa_HeroUnitov_Geroev, geroi)
    GroupAddGroup(udg_Gruppa_HeroUnitov_Geroev, grp)
    loop
        Picked = FirstOfGroup(grp)
        exitwhen Picked == null
        if IsUnitType(Picked, UNIT_TYPE_HERO) and GetPlayerId(GetOwningPlayer(Picked)) <= 8 and Picked != boss then
            GroupAddUnit(heroes, Picked)
        endif
        GroupRemoveUnit(grp, Picked)
    endloop
    FilterMostNearUnit(heroes, boss)
    Picked = null
    AddSpecialEffectTarget("Objects\\Spawnmodels\\Human\\HumanBlood\\HumanBloodSorceress.mdl", udg_Unit_FilterMostNearUnit, "chest")
    dammicheck = dammicheck + 1
    if dammicheck == 7 or dammicheck == $E or dammicheck == 21 then
        heroes2dummi = CreateGroup()
        heroes2 = CreateGroup()
        GroupAddGroup(udg_Gruppa_HeroUnitov_Geroev, heroes2dummi)
        RandomUnitFromGroup(1, heroes2dummi)
        GroupAddGroup(udg_GroupRandomUnitFromGroup, heroes2)
        targethero = FirstOfGroup(heroes2)
        dammi = CreateUnit(Player($B), 'h00U', GetUnitX(boss), GetUnitY(boss), .0)
        UnitApplyTimedLife(dammi, 'BTLF', 2.)
        UnitAddAbility(dammi, 'A0O4')
        IssuePointOrderById(dammi, $D0201, GetUnitX(targethero), GetUnitY(targethero))
        GroupClear(heroes2dummi)
        DestroyGroup(heroes2dummi)
        GroupClear(heroes2)
        DestroyGroup(heroes2)
        dammi = null
    endif
    if dammicheck == $A or dammicheck == 20 then
        dammi = CreateUnit(Player($B), 'h00U', GetUnitX(boss), GetUnitY(boss), .0)
        UnitApplyTimedLife(dammi, 'BTLF', 2.)
        UnitAddAbility(dammi, 'A06J')
        IssueTargetOrderById(dammi, $D02BC, udg_Unit_FilterMostNearUnit)
    endif
    if dammicheck == 21 then
        dammicheck = 0
    endif
    SaveInteger(udg_hash, hhpcheck, 4, dammicheck)
    if zaniat == false and GetRandomInt(2, 4) <= 2 then
        if random == 1 then
            if udg_Unit_FilterMostNearUnit != null then
                IssuePointOrderById(boss, $D009D, GetUnitX(udg_Unit_FilterMostNearUnit), GetUnitY(udg_Unit_FilterMostNearUnit))
            endif
        endif
        if random == 2 and SquareRoot(dx * dx + dy * dy) < 700 and cdgol <= 0 then
            IssueImmediateOrderById(boss, $D0080)
            zaniat = true
            tgol = CreateTimer()
            SaveBoolean(udg_hash, GetHandleId(boss), $A, zaniat)
            SaveInteger(udg_hash, GetHandleId(boss), $C, 20)
            SaveUnitHandle(udg_hash, GetHandleId(tgol), 1, boss)
            TimerStart(tgol, 4., false, function Trig_BossStart_golems_Actions)
        endif
        if random == 4 and SquareRoot(dx * dx + dy * dy) < 700 then
            IssueImmediateOrderById(boss, $D00B1)
        endif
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
        TimerStart(tend, 3., false, function Trig_BossStart_end_Actions)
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
        TimerStart(tend, 3., false, function Trig_BossStart_end_Actions)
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

function Trig_BossStart_frasa_Actions
    timer tfrasa = GetExpiredTimer()
    integer hfrasa = GetHandleId(tfrasa)
    unit boss = LoadUnitHandle(udg_hash, hfrasa, 1)
    integer random = GetRandomInt(1, 4)
    if GetUnitState(boss, UNIT_STATE_LIFE) > .405 then
        if random == 1 then
            TransmissionFromUnitWithNameBJ(bj_FORCE_ALL_PLAYERS, boss, "Pyrovulcanous the Sunderer", gg_snd_HeroFirelordWarcry1, "|cFFFF0000Всех сожгу!!!......Один останусь!!!|r", 0, 4.77, false)
        endif
        if random == 2 then
            TransmissionFromUnitWithNameBJ(bj_FORCE_ALL_PLAYERS, boss, "Pyrovulcanous the Sunderer", gg_snd_HeroFirelordYesAttack1, "|cFFFF0000Сожгу!!!......|r", 0, 2.13, false)
        endif
        if random == 3 then
            TransmissionFromUnitWithNameBJ(bj_FORCE_ALL_PLAYERS, boss, "Pyrovulcanous the Sunderer", gg_snd_HeroFirelordYesAttack2, "|cFFFF0000Всё поглотит огонь!!!...|r", 0, 3.2, false)
        endif
        if random == 4 then
            TransmissionFromUnitWithNameBJ(bj_FORCE_ALL_PLAYERS, boss, "Pyrovulcanous the Sunderer", gg_snd_HeroFirelordYesAttack3, "|cFFFF0000Испепелю!!!...|r", 0, 2.49, false)
        endif
    else
        FlushChildHashtable(udg_hash, hfrasa)
        DestroyTimer(tfrasa)
    endif
endfunction

function Trig_BossStart_5sec_Actions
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
    TimerStart(tfrasa, 14., true, function Trig_BossStart_frasa_Actions)
    SaveUnitHandle(udg_hash, hhpcheck, 1, boss)
    SaveInteger(udg_hash, hhpcheck, 2, stage)
    SaveTimerHandle(udg_hash, hhpcheck, 3, taltars)
    SaveBoolean(udg_hash, GetHandleId(boss), $A, zaniat)
    SaveInteger(udg_hash, GetHandleId(boss), $B, 0)
    SaveInteger(udg_hash, GetHandleId(boss), $C, 0)
    SaveInteger(udg_hash, hhpcheck, 4, 0)
    TimerStart(thpcheck, 1., true, function Trig_BossStart_hpcheck_Actions)
    TimerStart(taltars, 61., true, function Trig_BossStart_altars_Actions)
    DestroyTimer(t5sec)
    FlushChildHashtable(udg_hash, h5sec)
    GroupClear(gruppa)
    DestroyGroup(gruppa)
endfunction

function Trig_BossStart_3sec_Actions
    timer t3sec = GetExpiredTimer()
    integer h3sec = GetHandleId(t3sec)
    timer t5sec = CreateTimer()
    integer h5sec = GetHandleId(t5sec)
    unit boss = LoadUnitHandle(udg_hash, h3sec, 1)
    SaveUnitHandle(udg_hash, h5sec, 1, boss)
    TimerStart(t5sec, 5.25, false, function Trig_BossStart_5sec_Actions)
    ForceCinematicSubtitles(true)
    TransmissionFromUnitWithNameBJ(bj_FORCE_ALL_PLAYERS, boss, "Pyrovulcanous the Sunderer", gg_snd_HeroFirelordWarcry1, "|cFFFF0000Всех сожгу!!!......Один останусь!!!|r", 0, 5.07, false)
    DestroyTimer(t3sec)
    FlushChildHashtable(udg_hash, h3sec)
endfunction

function Trig_BossStart_Actions
    real xc = GetRectCenterX(gg_rct_6)
    real yc = GetRectCenterY(gg_rct_6)
    real xp = xc - 1216.
    real yp = yc + 1088.
    integer random
    integer end = 1
    group gruppa = CreateGroup()
    unit Picked
    real dist = -350
    unit boss = CreateUnit(Player($B), 'N00J', xc - 500, yc, .0)
    timer t3sec = CreateTimer()
    integer h3sec = GetHandleId(t3sec)
    udg_BossFightWeather = AddWeatherEffect(gg_rct_6, 'FDrh')
    EnableWeatherEffect(udg_BossFightWeather, true)
    DisableTrigger(gg_trg_Hero_Dead)
    EnableTrigger(gg_trg_FlameSpells)
    EnableTrigger(gg_trg_Upgrade_Summons)
    GroupAddGroup(udg_Gruppa_HeroUnitov_Geroev, gruppa)
    CinematicModeExBJ(true, bj_FORCE_ALL_PLAYERS, bj_CINEMODE_INTERFACEFADE)
    CinematicFadeBJ(1, .0, "ReplaceableTextures\\CameraMasks\\White_mask.blp", 0, 0, 0, 1)
    CinematicFadeBJ(0, 8.25, "ReplaceableTextures\\CameraMasks\\White_mask.blp", 0, 0, 0, 1)
    SetAttackSpeedAbilityLevel(boss, $F * CountPlayersInForceBJ(udg_IGRAET))
    SetAttackAbilityLevel(boss, 30 * CountPlayersInForceBJ(udg_IGRAET))
    SetArmorAbilityLevel(boss, 5 * CountPlayersInForceBJ(udg_IGRAET))
    SetUnitMaxState(boss, UNIT_STATE_MAX_LIFE, R2I(3000. * CountPlayersInForceBJ(udg_IGRAET)))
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
    SetHeroLevel(boss, 30, false)
    AddSpecialEffectTarget("Environment\\LargeBuildingFire\\LargeBuildingFire1.mdl", boss, "chest")
    AddSpecialEffectTarget("Environment\\LargeBuildingFire\\LargeBuildingFire1.mdl", boss, "hand,right")
    AddSpecialEffectTarget("Environment\\LargeBuildingFire\\LargeBuildingFire1.mdl", boss, "hand,left")
    AddSpecialEffectTarget("Environment\\LargeBuildingFire\\LargeBuildingFire2.mdl", boss, "head")
    UnitAddAbility(boss, 'A05T')
    UnitAddAbility(boss, 'A051')
    UnitAddAbility(boss, 'A05U')
    UnitAddAbility(boss, 'A004')
    PauseUnit(boss, true)
    SaveUnitHandle(udg_hash, h3sec, 1, boss)
    TimerStart(t3sec, 3., false, function Trig_BossStart_3sec_Actions)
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
                SetTerrainType(xp, yp, 'Ddrt', -1, 2, 1)
            else
                if random >= 4 and random <= 7 then
                    SetTerrainType(xp, yp, 'Dlvc', -1, 2, 1)
                else
                    SetTerrainType(xp, yp, 'Dlav', -1, 2, 1)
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

function InitTrig_BossStart
    gg_trg_BossStart = CreateTrigger()
    TriggerAddAction(gg_trg_BossStart, function Trig_BossStart_Actions)
endfunction
