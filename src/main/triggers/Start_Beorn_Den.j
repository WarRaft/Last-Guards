unit array udg_EnergyWallUnit
destructable array udg_EnergyWallBlock
unit array udg_BeornDenHouse
unit udg_BeornBoss = null
integer udg_Ishod_S_Beornami = 0
boolean udg_BeornBossFightEnd = false
trigger gg_trg_Start_Beorn_Den = null

function CreateEnergyWall takes integer start, integer end
    integer lopa = start
    integer lopb
    loop
        exitwhen lopa > end
        udg_EnergyWallUnit[lopa] = CreateUnit(Player($F), 'h00I', udg_EnergyWallX[lopa], udg_EnergyWallY[lopa], udg_EnergyWallAngle[lopa])
        lopb = 1
        loop
            exitwhen lopb > 7
            udg_EnergyWallBlock[(lopa - 1) * 7 + lopb] = CreateDestructable('YTpc', udg_EnergyWallX[lopa] - ((4 - lopb) * 128. - 64.) * Cos((udg_EnergyWallAngle[lopa] - 90.) * bj_DEGTORAD), udg_EnergyWallY[lopa] - ((4 - lopb) * 128. - 64.) * Sin((udg_EnergyWallAngle[lopa] - 90.) * bj_DEGTORAD), udg_EnergyWallAngle[lopa], 1., 0)
            lopb = lopb + 1
        endloop
        lopa = lopa + 1
    endloop
endfunction

function Trig_Beorn_Den_onbase_Actions
    timer tonbase = GetExpiredTimer()
    integer honbase = GetHandleId(tonbase)
    integer ishod = LoadInteger(udg_hash, honbase, 3)
    unit boss = udg_BeornBoss
    group gruppa = CreateGroup()
    unit Picked
    real xc = GetRectCenterX(gg_rct_Respawn_Heroes)
    real yc = GetRectCenterY(gg_rct_Respawn_Heroes)
    texttag txt
    real vel = .0221875
    real angle = 45. + GetRandomReal(.0, 90.)
    real xvel = vel * Cos(angle * bj_DEGTORAD)
    real yvel = vel * Sin(angle * bj_DEGTORAD)
    real perekluchatel = .1
    group g1 = CreateGroup()
    group g2 = CreateGroup()
    group g3 = CreateGroup()
    group g4 = CreateGroup()
    group g = CreateGroup()
    group grp = CreateGroup()
    integer lopb = 0
    integer lopa = 0
    RemoveUnit(udg_EnergyWallUnit[$A])
    RemoveUnit(udg_EnergyWallUnit[$B])
    lopb = 1
    loop
        exitwhen lopb > $B
        RemoveUnit(udg_EnergyWallUnit[lopb])
        lopb = lopb + 1
    endloop
    lopb = 1
    lopa = 0
    loop
        exitwhen lopa > $B
        lopa = lopa + 1
        loop
            exitwhen lopb > 7
            RemoveDestructable(udg_EnergyWallBlock[lopa * 7 + lopb])
            lopb = lopb + 1
        endloop
        lopb = 1
    endloop
    GroupEnumUnitsInRange(grp, 0, 0, 99999, null)
    KillSummonsAndIllusions(grp)
    DisableTrigger(gg_trg_UseBeornSpells)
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
        if ishod == 2 then
            txt = CreateTextTag()
            SetTextTagText(txt, "|cFFFFFF00+800|r", .045)
            SetTextTagPos(txt, GetUnitX(Picked), GetUnitY(Picked), .0)
            SetTextTagColor(txt, 0, 0, 0, 50)
            SetTextTagVelocity(txt, xvel, yvel)
            SetTextTagPermanent(txt, false)
            SetTextTagLifespan(txt, 4.)
            SetTextTagFadepoint(txt, .0)
            txt = null
            SetHeroStr(Picked, GetHeroStr(Picked, false) + 8, true)
            SetHeroAgi(Picked, GetHeroAgi(Picked, false) + 8, true)
            SetHeroInt(Picked, GetHeroInt(Picked, false) + 8, true)
            SetPlayerState(GetOwningPlayer(Picked), PLAYER_STATE_RESOURCE_GOLD, GetPlayerState(GetOwningPlayer(Picked), PLAYER_STATE_RESOURCE_GOLD) + 800)
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Items\\AIem\\AIemTarget.mdl", Picked, "overhead"))
            if GetLocalPlayer() == GetOwningPlayer(Picked) then
                DisplayTextToPlayer(GetLocalPlayer(), 0, 0, "Вы получили " + udg_ColorString[23] + I2S(800) + " золота|r!!!")
                DisplayTextToPlayer(GetLocalPlayer(), 0, 0, "Все характеристики вашего героя повышены на |cff99ccff8!|r")
            endif
        endif
        if GetLocalPlayer() == GetOwningPlayer(Picked) then
            ResetToGameCamera(.0)
        endif
        if ishod == 1 then
            DisplayTextToPlayer(GetOwningPlayer(Picked), 0, 0, "|cFFFF0000ВЫ ПРОИГРАЛИ БИТВУ С БЕОРНАМИ!!!|r")
        else
            DisplayTextToPlayer(GetOwningPlayer(Picked), 0, 0, "|cFFFFFF00ВЫ ПОБЕДИЛИ В БИТВЕ С БЕОРНАМИ!!!|r")
        endif
        if GetLocalPlayer() == GetOwningPlayer(Picked) then
            ResetToGameCamera(.0)
            PanCameraToTimed(xc, yc, .0)
            SelectUnit(Picked, true)
        endif
        GroupRemoveUnit(gruppa, Picked)
    endloop
    EnableTrigger(gg_trg_Hero_Dead)
    Picked = null
    GroupEnumUnitsInRect(g1, gg_rct_Les_1, null)
    GroupEnumUnitsInRect(g2, gg_rct_Les1_Dop1, null)
    GroupEnumUnitsInRect(g3, gg_rct_Les1_Dop2, null)
    GroupAddGroup(g1, g)
    GroupAddGroup(g2, g)
    GroupAddGroup(g3, g)
    GroupEnumUnitsInRange(g4, .0, .0, 999999., null)
    loop
        Picked = FirstOfGroup(g4)
        exitwhen Picked == null
        if GetUnitTypeId(Picked) == 'n01N' or GetUnitTypeId(Picked) == 'n01R' or GetUnitTypeId(Picked) == 'n01P' then
            GroupAddUnit(g, Picked)
        endif
        GroupRemoveUnit(g4, Picked)
    endloop
    DestroyGroup(g4)
    loop
        Picked = FirstOfGroup(g)
        exitwhen Picked == null
        if GetUnitTypeId(Picked) != 'h00C' and GetUnitTypeId(Picked) != 'h00B' and GetUnitTypeId(Picked) != 'h00U' then
            RemoveUnit(Picked)
        endif
        GroupRemoveUnit(g, Picked)
    endloop
    StartTimerBJ(udg_Timer_Nomera_Volni, false, 50.)
    CreateTimerDialogBJ(udg_Timer_Nomera_Volni, "Волна № |cFFFF0000" + (I2S(udg_Nomer_samoi_volni) + "|r"))
    udg_TimerDialog_Nomera_Volni = bj_lastCreatedTimerDialog
    TimerDialogSetTimeColorBJ(udg_TimerDialog_Nomera_Volni, 'd', 90., 30., 20.)
    udg_Is_Fast_Wave_Start_On_Off = true
    RemoveUnit(boss)
    DestroyGroup(gruppa)
    FlushChildHashtable(udg_hash, honbase)
    DestroyTimer(tonbase)
    DisableTrigger(gg_trg_Start_Beorn_Den)
endfunction

function Trig_Beorn_Den_end_Actions
    timer tend = GetExpiredTimer()
    integer hend = GetHandleId(tend)
    unit boss = udg_BeornBoss
    integer lop = 0
    integer ishod = udg_Ishod_S_Beornami
    timer tonbase = CreateTimer()
    integer honbase = GetHandleId(tonbase)
    group g1 = CreateGroup()
    group g2 = CreateGroup()
    group g22 = CreateGroup()
    group g3 = CreateGroup()
    group g = CreateGroup()
    group gg
    unit Picked
    DestroyEffect(LoadEffectHandle(udg_hash, GetHandleId(boss), $87))
    SaveUnitHandle(udg_hash, honbase, 1, boss)
    SaveInteger(udg_hash, honbase, 3, ishod)
    GroupEnumUnitsInRect(g1, gg_rct_Les_1, null)
    GroupEnumUnitsInRect(g2, gg_rct_Les1_Dop1, null)
    GroupEnumUnitsInRect(g3, gg_rct_Les1_Dop2, null)
    GroupAddGroup(g1, g)
    GroupAddGroup(g2, g)
    GroupAddGroup(g3, g)
    loop
        exitwhen lop > 9
        if GetLocalPlayer() == Player(lop) then
            CameraSetupApplyForceDuration(gg_cam_Camera_Beorn_Den1, true, .0)
            SetCameraRotateMode(GetRectCenterX(gg_rct_Beorn_Boss_Area), GetRectCenterY(gg_rct_Beorn_Boss_Area), bj_DEGTORAD * 360., 5.)
        endif
        lop = lop + 1
    endloop
    TimerStart(tonbase, 5., false, function Trig_Beorn_Den_onbase_Actions)
    if ishod == 1 then
        IssuePointOrderById(boss, $D0012, GetRectCenterX(gg_rct_Beorn_Boss_Area), GetRectCenterY(gg_rct_Beorn_Boss_Area))
    else
        udg_IsBeronsFightWin = false
        gg = CreateGroup()
        GroupAddGroup(udg_PortalCastersMagi, gg)
        loop
            Picked = FirstOfGroup(gg)
            exitwhen Picked == null
            UnitAddAbility(Picked, 'A0OL')
            GroupRemoveUnit(gg, Picked)
        endloop
        DestroyGroup(gg)
        loop
            Picked = FirstOfGroup(g)
            exitwhen Picked == null
            if GetOwningPlayer(Picked) == Player($B) then
                KillUnit(Picked)
            endif
            GroupRemoveUnit(g, Picked)
        endloop
    endif
    g22 = CreateGroup()
    GroupEnumUnitsInRange(g22, 0, 0, 99999, null)
    KillSummonsAndIllusions(g22)
    CinematicModeExBJ(true, bj_FORCE_ALL_PLAYERS, bj_CINEMODE_INTERFACEFADE)
    CinematicFadeBJ(1, 5., "ReplaceableTextures\\CameraMasks\\White_mask.blp", 0, 0, 0, 1)
    FlushChildHashtable(udg_hash, hend)
    DestroyTimer(tend)
    DestroyGroup(g)
endfunction

function Trig_Beorn_Den_Boss_hpcheck_Actions
    unit boss = udg_BeornBoss
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    integer maxwait = LoadInteger(udg_hash, h, 1)
    integer wait = LoadInteger(udg_hash, h, 2)
    integer cdskill = LoadInteger(udg_hash, h, 3)
    integer itemrand = R2I($A + 5 * CountPlayersInForceBJ(udg_IGRAET))
    real itemx = GetRandomReal(1000., 1650.)
    real itemy = GetRandomReal(-9800., -10200.)
    unit beorn
    if GetUnitState(boss, UNIT_STATE_LIFE) > .405 and udg_BeornBossFightEnd == false then
        if GetRandomInt(1, 'd') <= itemrand then
            CreatePotion(itemx, itemy, 1, 4)
        endif
        if cdskill < 8 then
            SaveInteger(udg_hash, h, 3, cdskill + 1)
        endif
        if cdskill >= 8 then
            IssueImmediateOrderById(boss, $D0105)
            SaveInteger(udg_hash, h, 3, 0)
        endif
        if wait < maxwait then
            SaveInteger(udg_hash, h, 2, wait + 1)
        endif
        if wait >= maxwait then
            SaveInteger(udg_hash, h, 2, 0)
            beorn = CreateUnit(Player($B), 'n01R', itemx, itemy, GetRandomReal(.0, 360.))
            UnitApplyTimedLife(beorn, 'BTLF', 60.)
            DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Orc\\FeralSpirit\\feralspiritdone.mdl", itemx, itemy))
        endif
    else
        DestroyTimer(t)
    endif
endfunction

function Trig_Beorn_Den_HeroInHeroArea_Check_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    group gruppa = CreateGroup()
    group g2
    unit Picked
    real x
    real y
    integer countrct = 0
    real dist = 1.
    GroupAddGroup(udg_Gruppa_HeroUnitov_Geroev, gruppa)
    loop
        Picked = FirstOfGroup(gruppa)
        exitwhen Picked == null
        x = GetUnitX(Picked)
        y = GetUnitY(Picked)
        if GetRectMinX(gg_rct_Beorn_Boss_Area) <= x and x <= GetRectMaxX(gg_rct_Beorn_Boss_Area) and GetRectMinY(gg_rct_Beorn_Boss_Area) <= y and y <= GetRectMaxY(gg_rct_Beorn_Boss_Area) then
            countrct = 1
        endif
        GroupRemoveUnit(gruppa, Picked)
    endloop
    if countrct == 1 then
        CreateEnergyWall($A, $B)
        GroupClear(gruppa)
        DestroyGroup(gruppa)
        g2 = CreateGroup()
        GroupEnumUnitsInRange(g2, 0, 0, 99999, null)
        KillSummonsAndIllusions(g2)
        gruppa = CreateGroup()
        GroupAddGroup(udg_Gruppa_HeroUnitov_Geroev, gruppa)
        loop
            Picked = FirstOfGroup(gruppa)
            exitwhen Picked == null
            SetUnitPosition(Picked, 1320. + dist, -9540.)
            DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Human\\MassTeleport\\MassTeleportTarget.mdl", 1320. + dist, -9540.))
            if dist > .0 then
                dist = -dist - 50.
            else
                dist = -dist + 50.
            endif
            SetUnitFacing(Picked, 270.)
            if GetLocalPlayer() == GetOwningPlayer(Picked) then
                CameraSetupApplyForceDuration(gg_cam_Camera_Beorn_Den6, true, 1.)
                ClearSelection()
                SelectUnit(Picked, true)
            endif
            GroupRemoveUnit(gruppa, Picked)
        endloop
        SetAttackAbilityLevel(udg_BeornBoss, $F * CountPlayersInForceBJ(udg_IGRAET))
        SetArmorAbilityLevel(udg_BeornBoss, 3 * CountPlayersInForceBJ(udg_IGRAET))
        SetUnitMaxState(udg_BeornBoss, UNIT_STATE_MAX_LIFE, R2I(800. * CountPlayersInForceBJ(udg_IGRAET)))
        SetUnitInvulnerable(udg_BeornBoss, false)
        IssueImmediateOrderById(udg_BeornBoss, $D0004)
        DestroyTimer(t)
        t = CreateTimer()
        h = GetHandleId(t)
        SaveInteger(udg_hash, h, 1, R2I(22. - CountPlayersInForceBJ(udg_IGRAET) * 2.))
        SaveInteger(udg_hash, h, 2, 0)
        SaveInteger(udg_hash, h, 3, 0)
        TimerStart(t, 1., true, function Trig_Beorn_Den_Boss_hpcheck_Actions)
    endif
    GroupClear(gruppa)
    DestroyGroup(gruppa)
endfunction

function Trig_Beorn_Den_Shamans_HP_Check_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit sh1 = LoadUnitHandle(udg_hash, h, 1)
    unit sh2 = LoadUnitHandle(udg_hash, h, 2)
    unit sh3 = LoadUnitHandle(udg_hash, h, 3)
    integer lopb
    if GetUnitState(sh1, UNIT_STATE_LIFE) < .0 or sh1 == null and GetUnitState(sh2, UNIT_STATE_LIFE) < .0 or sh2 == null and GetUnitState(sh3, UNIT_STATE_LIFE) < .0 or sh3 == null then
        DestroyTimer(t)
        RemoveUnit(udg_EnergyWallUnit[$A])
        RemoveUnit(udg_EnergyWallUnit[$B])
        lopb = 1
        loop
            exitwhen lopb > 7
            RemoveDestructable(udg_EnergyWallBlock[63 + lopb])
            RemoveDestructable(udg_EnergyWallBlock[70 + lopb])
            lopb = lopb + 1
        endloop
        t = CreateTimer()
        TimerStart(t, 1., true, function Trig_Beorn_Den_HeroInHeroArea_Check_Actions)
    endif
endfunction

function Trig_Beorn_Shamans_Animation_Check_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit sh1 = LoadUnitHandle(udg_hash, h, 1)
    if GetUnitState(sh1, UNIT_STATE_LIFE) > .405 then
        SetUnitAnimationByIndex(sh1, 3)
    else
        DestroyTimer(t)
        FlushChildHashtable(udg_hash, h)
    endif
endfunction

function Trig_Beorn_Den_HP_Check_Actions
    timer t = GetExpiredTimer()
    integer players = CountPlayersInForceBJ(udg_IGRAET)
    integer lopa = 1
    integer countmelee = 1 + R2I(players / 4)
    real dist = 1.
    integer h
    unit u
    timer t1
    integer h1
    if GetUnitState(udg_BeornDenHouse[1], UNIT_STATE_LIFE) < .405 and GetUnitState(udg_BeornDenHouse[2], UNIT_STATE_LIFE) < .405 then
        DestroyTimer(t)
        t = CreateTimer()
        h = GetHandleId(t)
        u = CreateUnit(Player($B), 'n01Q', 1900., -8000., 270.)
        UnitAddAbility(u, 'Abun')
        UnitAddType(u, UNIT_TYPE_PEON)
        PauseUnit(u, true)
        SetUnitAnimationByIndex(u, 3)
        SetUnitMoveSpeed(u, 0)
        t1 = CreateTimer()
        h1 = GetHandleId(t1)
        SaveUnitHandle(udg_hash, h1, 1, u)
        TimerStart(t1, 1., true, function Trig_Beorn_Shamans_Animation_Check_Actions)
        SaveUnitHandle(udg_hash, h, 1, u)
        loop
            exitwhen lopa > countmelee
            CreateUnit(Player($B), 'n01R', 1900. + dist, -8000., 270.)
            if dist > .0 then
                dist = -dist - 50.
            else
                dist = -dist + 50.
            endif
            lopa = lopa + 1
        endloop
        lopa = 1
        dist = 1.
        u = CreateUnit(Player($B), 'n01Q', 2400., -8850., 90.)
        UnitAddAbility(u, 'Abun')
        UnitAddType(u, UNIT_TYPE_PEON)
        PauseUnit(u, true)
        SetUnitAnimationByIndex(u, 3)
        SetUnitMoveSpeed(u, 0)
        t1 = CreateTimer()
        h1 = GetHandleId(t1)
        SaveUnitHandle(udg_hash, h1, 1, u)
        TimerStart(t1, 1., true, function Trig_Beorn_Shamans_Animation_Check_Actions)
        SaveUnitHandle(udg_hash, h, 2, u)
        loop
            exitwhen lopa > countmelee
            CreateUnit(Player($B), 'n01R', 2400. + dist, -8600., 90.)
            if dist > .0 then
                dist = -dist - 50.
            else
                dist = -dist + 50.
            endif
            lopa = lopa + 1
        endloop
        lopa = 1
        dist = 1.
        u = CreateUnit(Player($B), 'n01Q', 850., -8900., .0)
        UnitAddAbility(u, 'Abun')
        UnitAddType(u, UNIT_TYPE_PEON)
        PauseUnit(u, true)
        SetUnitAnimationByIndex(u, 3)
        SetUnitMoveSpeed(u, 0)
        SaveUnitHandle(udg_hash, h, 3, u)
        t1 = CreateTimer()
        h1 = GetHandleId(t1)
        SaveUnitHandle(udg_hash, h1, 1, u)
        TimerStart(t1, 1., true, function Trig_Beorn_Shamans_Animation_Check_Actions)
        loop
            exitwhen lopa > countmelee
            CreateUnit(Player($B), 'n01R', 850. + dist, -8700., .0)
            if dist > .0 then
                dist = -dist - 50.
            else
                dist = -dist + 50.
            endif
            lopa = lopa + 1
        endloop
        lopa = 1
        dist = 1.
        TimerStart(t, 1., true, function Trig_Beorn_Den_Shamans_HP_Check_Actions)
    endif
endfunction

function Trig_Beorn_Den_Create_Beorns2_Actions
    timer t = GetExpiredTimer()
    integer players = CountPlayersInForceBJ(udg_IGRAET)
    integer countmelee = 1 + R2I(players / 3)
    integer lopa = 1
    real dist = 1.
    unit u
    unit hero
    group g = CreateGroup()
    if GetUnitState(udg_BeornDenHouse[2], UNIT_STATE_LIFE) > .0 then
        GroupAddGroup(udg_Gruppa_HeroUnitov_Geroev, g)
        loop
            exitwhen lopa > countmelee
            u = CreateUnit(Player($B), 'n01N', 70. + dist, -8870., 90.)
            DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Orc\\FeralSpirit\\feralspiritdone.mdl", GetUnitX(u), GetUnitY(u)))
            RandomUnitFromGroup(1, g)
            hero = FirstOfGroup(udg_GroupRandomUnitFromGroup)
            IssuePointOrderById(u, $D000F, GetUnitX(hero), GetUnitY(hero))
            u = null
            u = CreateUnit(Player($B), 'n01P', 70. + dist, -9000., 90.)
            DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Orc\\FeralSpirit\\feralspiritdone.mdl", GetUnitX(u), GetUnitY(u)))
            IssuePointOrderById(u, $D000F, GetUnitX(hero), GetUnitY(hero))
            u = null
            GroupClear(g)
            DestroyGroup(g)
            g = null
            if dist > .0 then
                dist = -dist - 50.
            else
                dist = -dist + 50.
            endif
            lopa = lopa + 1
        endloop
        TimerStart(t, 30., false, function Trig_Beorn_Den_Create_Beorns2_Actions)
    else
        DestroyTimer(t)
    endif
endfunction

function Trig_Beorn_Den_Create_Beorns_Actions
    timer t = GetExpiredTimer()
    integer players = CountPlayersInForceBJ(udg_IGRAET)
    integer countmelee = 1 + R2I(players / 3)
    integer lopa = 1
    real dist = 1.
    unit u
    unit hero
    group g = CreateGroup()
    if GetUnitState(udg_BeornDenHouse[1], UNIT_STATE_LIFE) > .0 then
        GroupAddGroup(udg_Gruppa_HeroUnitov_Geroev, g)
        loop
            exitwhen lopa > countmelee
            u = CreateUnit(Player($B), 'n01N', 500., -8400. + dist, .0)
            DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Orc\\FeralSpirit\\feralspiritdone.mdl", GetUnitX(u), GetUnitY(u)))
            RandomUnitFromGroup(1, g)
            hero = FirstOfGroup(udg_GroupRandomUnitFromGroup)
            IssuePointOrderById(u, $D000F, GetUnitX(hero), GetUnitY(hero))
            u = null
            u = CreateUnit(Player($B), 'n01P', 300., -8400. + dist, .0)
            DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Orc\\FeralSpirit\\feralspiritdone.mdl", GetUnitX(u), GetUnitY(u)))
            IssuePointOrderById(u, $D000F, GetUnitX(hero), GetUnitY(hero))
            u = null
            GroupClear(g)
            DestroyGroup(g)
            g = null
            if dist > .0 then
                dist = -dist - 50.
            else
                dist = -dist + 50.
            endif
            lopa = lopa + 1
        endloop
        TimerStart(t, 35., false, function Trig_Beorn_Den_Create_Beorns_Actions)
    else
        DestroyTimer(t)
    endif
endfunction

function Trig_Start_Beorn_Den_5sec_Actions
    timer t5sec = GetExpiredTimer()
    integer h5sec = GetHandleId(t5sec)
    group gruppa = CreateGroup()
    unit Picked
    timer thpcheck = CreateTimer()
    timer tbeorn = CreateTimer()
    timer tbeorn2 = CreateTimer()
    GroupAddGroup(udg_Gruppa_HeroUnitov_Geroev, gruppa)
    CinematicModeExBJ(false, bj_FORCE_ALL_PLAYERS, bj_CINEMODE_INTERFACEFADE)
    loop
        Picked = FirstOfGroup(gruppa)
        exitwhen Picked == null
        PauseUnit(Picked, false)
        if GetLocalPlayer() == GetOwningPlayer(Picked) then
            ClearSelection()
            SelectUnit(Picked, true)
            ResetToGameCamera(.0)
            PanCameraToTimed(2090., -8300., .0)
        endif
        GroupRemoveUnit(gruppa, Picked)
    endloop
    TimerStart(thpcheck, 1., true, function Trig_Beorn_Den_HP_Check_Actions)
    TimerStart(tbeorn, 2., false, function Trig_Beorn_Den_Create_Beorns_Actions)
    TimerStart(tbeorn2, 17., false, function Trig_Beorn_Den_Create_Beorns2_Actions)
    DestroyTimer(t5sec)
    FlushChildHashtable(udg_hash, h5sec)
    GroupClear(gruppa)
    DestroyGroup(gruppa)
endfunction

function Trig_Start_Beorn_Den_6sec_Actions
    timer t3sec = GetExpiredTimer()
    integer h3sec = GetHandleId(t3sec)
    timer t5sec = CreateTimer()
    integer h5sec = GetHandleId(t5sec)
    unit boss = LoadUnitHandle(udg_hash, h3sec, 1)
    group gruppa = CreateGroup()
    unit Picked
    unit support = CreateUnit(Player($F), 'h00J', .0, .0, .0)
    UnitApplyTimedLife(support, 'BTLF', 20.)
    SaveUnitHandle(udg_hash, h5sec, 1, boss)
    TimerStart(t5sec, 7., false, function Trig_Start_Beorn_Den_5sec_Actions)
    GroupAddGroup(udg_Gruppa_HeroUnitov_Geroev, gruppa)
    loop
        Picked = FirstOfGroup(gruppa)
        exitwhen Picked == null
        if GetLocalPlayer() == GetOwningPlayer(Picked) then
            CameraSetupApplyForceDuration(gg_cam_Camera_Beorn_Den3, true, .0)
            CameraSetupApplyForceDuration(gg_cam_Camera_Beorn_Den4, true, 7.)
        endif
        GroupRemoveUnit(gruppa, Picked)
    endloop
    TransmissionFromUnitWithNameBJ(bj_FORCE_ALL_PLAYERS, support, "Помощник", null, "|cff99ccffДля этого уничтожьте две Хижины Беорнов, а затем... Ну, как-нибудь уберите магическую защиту и войдите в логово Старейшины Беорнов. Удачи...|r", 0, 7., false)
    DestroyTimer(t3sec)
    FlushChildHashtable(udg_hash, h3sec)
endfunction

function Trig_Start_Beorn_Den_4sec_Actions
    timer t3sec = GetExpiredTimer()
    integer h3sec = GetHandleId(t3sec)
    timer t6sec = CreateTimer()
    integer h6sec = GetHandleId(t6sec)
    unit boss = LoadUnitHandle(udg_hash, h3sec, 1)
    unit support = CreateUnit(Player($F), 'h00J', .0, .0, .0)
    UnitApplyTimedLife(support, 'BTLF', 20.)
    SaveUnitHandle(udg_hash, h6sec, 1, boss)
    TimerStart(t6sec, 8., false, function Trig_Start_Beorn_Den_6sec_Actions)
    TransmissionFromUnitWithNameBJ(bj_FORCE_ALL_PLAYERS, support, "Помощник", null, "|cff99ccffУничтожьте Старейшину Беорнов, для того чтобы получить награду золотом, бонусы для своего героя и усилить стражей-заклинателей на базе|r", 0, 8., false)
    DestroyTimer(t3sec)
    FlushChildHashtable(udg_hash, h3sec)
endfunction

function Trig_Start_Beorn_Den_Check_Rects_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit boss = LoadUnitHandle(udg_hash, h, 1)
    group gruppa = CreateGroup()
    unit Picked
    real x
    real y
    integer countrct
    if GetUnitState(boss, UNIT_STATE_LIFE) > .0 then
        x = GetUnitX(boss)
        y = GetUnitY(boss)
        if not (GetRectMinX(gg_rct_Beorn_Boss_Area2) <= x and x <= GetRectMaxX(gg_rct_Beorn_Boss_Area2) and GetRectMinY(gg_rct_Beorn_Boss_Area2) <= y and y <= GetRectMaxY(gg_rct_Beorn_Boss_Area2)) then
            SetUnitPosition(boss, 1400., -9900.)
            SetUnitFacing(boss, 90.)
            DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Human\\MassTeleport\\MassTeleportTarget.mdl", 1400., -9900.))
        endif
        GroupAddGroup(udg_Gruppa_HeroUnitov_Geroev, gruppa)
        loop
            Picked = FirstOfGroup(gruppa)
            exitwhen Picked == null
            x = GetUnitX(Picked)
            y = GetUnitY(Picked)
            countrct = 0
            if GetRectMinX(gg_rct_Les_1) <= x and x <= GetRectMaxX(gg_rct_Les_1) and GetRectMinY(gg_rct_Les_1) <= y and y <= GetRectMaxY(gg_rct_Les_1) then
                countrct = 1
            endif
            if GetRectMinX(gg_rct_Les1_Dop1) <= x and x <= GetRectMaxX(gg_rct_Les1_Dop1) and GetRectMinY(gg_rct_Les1_Dop1) <= y and y <= GetRectMaxY(gg_rct_Les1_Dop1) then
                countrct = 1
            endif
            if GetRectMinX(gg_rct_Les1_Dop2) <= x and x <= GetRectMaxX(gg_rct_Les1_Dop2) and GetRectMinY(gg_rct_Les1_Dop2) <= y and y <= GetRectMaxY(gg_rct_Les1_Dop2) then
                countrct = 1
            endif
            if countrct == 0 then
                if GetLocalPlayer() == GetOwningPlayer(Picked) then
                    ClearSelection()
                    SelectUnit(Picked, true)
                    CameraSetupApplyForceDuration(gg_cam_Camera_Beorn_Den5, true, .0)
                endif
                SetUnitPosition(Picked, 2090., -8300.)
                SetUnitFacing(Picked, 180.)
            endif
            GroupRemoveUnit(gruppa, Picked)
        endloop
    else
        DestroyTimer(t)
        FlushChildHashtable(udg_hash, h)
    endif
    GroupClear(gruppa)
    DestroyGroup(gruppa)
endfunction

function Trig_Start_Beorn_Den_Check_Alive_Units_Actions
    timer t = GetExpiredTimer()
    group gruppa = CreateGroup()
    unit Picked
    boolean alive = false
    boolean start = false
    if GetUnitState(udg_BeornBoss, UNIT_STATE_LIFE) < .405 then
        udg_Ishod_S_Beornami = 2
        start = true
    endif
    GroupAddGroup(udg_Gruppa_HeroUnitov_Geroev, gruppa)
    loop
        Picked = FirstOfGroup(gruppa)
        exitwhen Picked == null
        if GetUnitState(Picked, UNIT_STATE_LIFE) > .405 then
            alive = true
        endif
        GroupRemoveUnit(gruppa, Picked)
    endloop
    if alive == false then
        udg_Ishod_S_Beornami = 1
        start = true
    endif
    if start then
        DestroyTimer(t)
        udg_BeornBossFightEnd = true
        t = CreateTimer()
        TimerStart(t, 1., false, function Trig_Beorn_Den_end_Actions)
    endif
    GroupClear(gruppa)
    DestroyGroup(gruppa)
endfunction

function Trig_Start_Beorn_Den_Actions
    group gruppa = CreateGroup()
    unit Picked
    real dist = 1.
    unit boss = CreateUnit(Player($B), 'n01S', 1400., -9950., 90.)
    timer t3sec = CreateTimer()
    integer h3sec = GetHandleId(t3sec)
    timer tobl = CreateTimer()
    integer hobl = GetHandleId(tobl)
    timer talive = CreateTimer()
    group grp = CreateGroup()
    GroupEnumUnitsInRange(grp, 0, 0, 99999, null)
    KillSummonsAndIllusions(grp)
    CreateEnergyWall(1, $B)
    udg_BeornBoss = boss
    SetUnitInvulnerable(boss, true)
    CreateUnit(Player($B), 'n01R', 1200., -9900., 90.)
    IssueImmediateOrderById(bj_lastCreatedUnit, $D0019)
    CreateUnit(Player($B), 'n01R', 1600., -9900., 90.)
    IssueImmediateOrderById(bj_lastCreatedUnit, $D0019)
    udg_BeornDenHouse[1] = CreateUnit(Player($B), 'n01O', 440., -8060., 270.)
    udg_BeornDenHouse[2] = CreateUnit(Player($B), 'n01O', -140., -9150., 270.)
    DisableTrigger(gg_trg_Hero_Dead)
    IssueImmediateOrderById(udg_BeornBoss, $D0019)
    EnableTrigger(gg_trg_UseBeornSpells)
    GroupAddGroup(udg_Gruppa_HeroUnitov_Geroev, gruppa)
    CinematicModeExBJ(true, bj_FORCE_ALL_PLAYERS, bj_CINEMODE_INTERFACEFADE)
    CinematicFadeBJ(1, .0, "ReplaceableTextures\\CameraMasks\\White_mask.blp", 0, 0, 0, 1)
    CinematicFadeBJ(0, 4., "ReplaceableTextures\\CameraMasks\\White_mask.blp", 0, 0, 0, 1)
    loop
        Picked = FirstOfGroup(gruppa)
        exitwhen Picked == null
        SetUnitPosition(Picked, 2090., -8300. + dist)
        if dist > .0 then
            dist = -dist - 50.
        else
            dist = -dist + 50.
        endif
        SetUnitFacing(Picked, 180.)
        PauseUnit(Picked, true)
        ClearSelection()
        if GetLocalPlayer() == GetOwningPlayer(Picked) then
            CameraSetupApplyForceDuration(gg_cam_Camera_Beorn_Den1, true, .0)
            CameraSetupApplyForceDuration(gg_cam_Camera_Beorn_Den2, true, 12.)
        endif
        GroupRemoveUnit(gruppa, Picked)
    endloop
    SaveUnitHandle(udg_hash, h3sec, 1, boss)
    TimerStart(t3sec, 4., false, function Trig_Start_Beorn_Den_4sec_Actions)
    ShowAndFlushAllPlayerDamage(true)
    TimerStart(udg_TimerShowAndFlushAllPlayerDmg, 10000., false, null)
    SaveUnitHandle(udg_hash, hobl, 1, boss)
    TimerStart(tobl, 1., true, function Trig_Start_Beorn_Den_Check_Rects_Actions)
    TimerStart(talive, 1., true, function Trig_Start_Beorn_Den_Check_Alive_Units_Actions)
    GroupClear(gruppa)
    DestroyGroup(gruppa)
endfunction

function InitTrig_Start_Beorn_Den
    gg_trg_Start_Beorn_Den = CreateTrigger()
    TriggerAddAction(gg_trg_Start_Beorn_Den, function Trig_Start_Beorn_Den_Actions)
endfunction
