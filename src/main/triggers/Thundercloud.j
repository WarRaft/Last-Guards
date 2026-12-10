trigger gg_trg_Thundercloud = null

function Trig_Thundercloud_lightning_Actions
    timer tl = GetExpiredTimer()
    integer hl = GetHandleId(tl)
    integer lop = 0
    lightning l
    loop
        exitwhen lop > 5
        l = LoadLightningHandle(udg_hash, hl, lop)
        DestroyLightning(l)
        l = null
        lop = lop + 1
    endloop
    FlushChildHashtable(udg_hash, hl)
    DestroyTimer(tl)
endfunction

function Trig_Thundercloud_move_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit cloud = LoadUnitHandle(udg_hash, h, 1)
    real x = LoadReal(udg_hash, h, 2)
    real y = LoadReal(udg_hash, h, 3)
    real angle = LoadReal(udg_hash, h, 4)
    integer stage = LoadInteger(udg_hash, h, 5)
    unit caster = LoadUnitHandle(udg_hash, h, 7)
    real xp = LoadReal(udg_hash, h, 8)
    real yp = LoadReal(udg_hash, h, 9)
    real damage = LoadReal(udg_hash, h, $A)
    player p = LoadPlayerHandle(udg_hash, h, $B)
    integer lop = 0
    real xu = GetUnitX(cloud)
    real yu = GetUnitY(cloud)
    real distance = SquareRoot((xp - xu) * (xp - xu) + (yp - yu) * (yp - yu))
    real xt
    real yt
    unit slower
    timer tl
    integer hl
    group g
    unit Picked
    lightning l
    real between
    effect efcloud
    location locz
    location loccloudz = GetUnitLoc(cloud)
    if distance < 3.75 then
        stage = stage + 1
        SaveInteger(udg_hash, h, 5, stage)
        tl = CreateTimer()
        hl = GetHandleId(tl)
        loop
            exitwhen lop > 4
            xt = xp + 150. * Cos(lop * 72. * bj_DEGTORAD)
            yt = yp + 150. * Sin(lop * 72. * bj_DEGTORAD)
            locz = Location(xt, yt)
            l = AddLightningEx("FORK", true, xu, yu, 425. + GetLocationZ(loccloudz), xt, yt, -50. + GetLocationZ(locz))
            DestroyEffect(AddSpecialEffect("Abilities\\Weapons\\Bolt\\BoltImpact.mdl", xt, yt))
            SaveLightningHandle(udg_hash, hl, lop, l)
            l = null
            lop = lop + 1
            RemoveLocation(locz)
            locz = null
        endloop
        locz = Location(xt, yt)
        l = AddLightningEx("FORK", true, xu, yu, 425. + GetLocationZ(loccloudz), xp, yp, -50. + GetLocationZ(locz))
        DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Human\\ThunderClap\\ThunderClapCaster.mdl", xp, yp))
        DestroyEffect(AddSpecialEffect("Abilities\\Weapons\\Bolt\\BoltImpact.mdl", xp, yp))
        SaveLightningHandle(udg_hash, hl, 5, l)
        RemoveLocation(locz)
        g = CreateGroup()
        GroupEnumUnitsInRange(g, xp, yp, $E1, null)
        loop
            Picked = FirstOfGroup(g)
            exitwhen Picked == null
            if IsUnitEnemy(Picked, p) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and GetUnitTypeId(Picked) != 'h00U' then
                UnitDamageTarget(caster, Picked, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
                slower = CreateUnit(p, 'h00U', xp, yp, .0)
                UnitApplyTimedLife(slower, 'BTLF', .75)
                UnitAddAbility(slower, 'A07S')
                SetUnitAbilityLevel(slower, 'A07S', GetUnitAbilityLevel(caster, 'A07N'))
                IssueTargetOrderById(slower, $D006B, Picked)
                slower = null
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\Bolt\\BoltImpact.mdl", Picked, "origin"))
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Items\\AIlb\\AIlbSpecialArt.mdl", Picked, "chest"))
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Orc\\LightningShield\\LightningShieldBuff.mdl", Picked, "origin"))
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\FarseerMissile\\FarseerMissile.mdl", Picked, "chest"))
            endif
            GroupRemoveUnit(g, Picked)
        endloop
        TimerStart(tl, .6, false, function Trig_Thundercloud_lightning_Actions)
        xp = x + GetRandomReal(200., 250.) * Cos((stage * 120. + angle) * bj_DEGTORAD)
        yp = y + GetRandomReal(200., 250.) * Sin((stage * 120. + angle) * bj_DEGTORAD)
        SaveReal(udg_hash, h, 8, xp)
        SaveReal(udg_hash, h, 9, yp)
        DestroyGroup(g)
        if stage >= 4 then
            efcloud = LoadEffectHandle(udg_hash, h, 6)
            DestroyEffect(efcloud)
            KillUnit(cloud)
            FlushChildHashtable(udg_hash, h)
            DestroyTimer(t)
        endif
    else
        between = bj_RADTODEG * Atan2(yp - yu, xp - xu)
        xu = xu + 5. * Cos(between * bj_DEGTORAD)
        yu = yu + 5. * Sin(between * bj_DEGTORAD)
        if IsTerrainPathable(xu, yu, PATHING_TYPE_FLYABILITY) == false then
            SetUnitPosition(cloud, xu, yu)
        else
            efcloud = LoadEffectHandle(udg_hash, h, 6)
            DestroyEffect(efcloud)
            KillUnit(cloud)
            FlushChildHashtable(udg_hash, h)
            DestroyTimer(t)
        endif
    endif
    RemoveLocation(loccloudz)
endfunction

function Trig_Thundercloud_Actions
    unit caster = GetSpellAbilityUnit()
    unit caster2
    integer lvl = GetUnitAbilityLevel(caster, 'A07N')
    integer lvlult = GetUnitAbilityLevel(caster, 'A07P')
    integer lvlultup = GetUnitAbilityLevel(caster, 'A0Q6')
    location loc = GetSpellTargetLoc()
    real x = GetLocationX(loc)
    real y = GetLocationY(loc)
    integer stage = 0
    unit cloud = CreateUnit(GetOwningPlayer(caster), 'h00U', x, y, .0)
    effect efcloud
    real angle = GetRandomReal(.0, 360.)
    real damage = (.12 * GetUnitAbilityLevel(caster, 'A07P') + 1.) * (5. + 25. * lvl + (.1 + .05 * lvl) * GetHeroInt(caster, true))
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    player p
    if lvlult > 0 then
        damage = (.12 * lvlult + 1.) * (5. + 25. * lvl + (.1 + .05 * lvl) * GetHeroInt(caster, true))
    endif
    if lvlultup > 0 then
        damage = (.17 * lvlultup + 1.) * (5. + 25. * lvl + (.1 + .05 * lvl) * GetHeroInt(caster, true))
    endif
    if GetOwningPlayer(caster) == Player($F) then
        p = LoadPlayerHandle(udg_hash, GetHandleId(caster), 1)
        caster2 = LoadUnitHandle(udg_hash, GetHandleId(caster), 2)
        FlushChildHashtable(udg_hash, GetHandleId(caster))
    else
        p = GetOwningPlayer(caster)
        caster2 = caster
    endif
    UnitAddAbility(cloud, 'Amrf')
    UnitRemoveAbility(cloud, 'Amrf')
    SetUnitFlyHeight(cloud, 350. + GetLocationZ(loc), .0)
    SetUnitScale(cloud, 1.35, 1.35, 1.35)
    SetUnitPosition(cloud, x, y)
    efcloud = AddSpecialEffectTarget("war3mapImported\\OutlandStorm.mdx", cloud, "origin")
    SaveUnitHandle(udg_hash, h, 1, cloud)
    SaveReal(udg_hash, h, 2, x)
    SaveReal(udg_hash, h, 3, y)
    SaveReal(udg_hash, h, 4, angle)
    SaveInteger(udg_hash, h, 5, stage)
    SaveEffectHandle(udg_hash, h, 6, efcloud)
    SaveUnitHandle(udg_hash, h, 7, caster2)
    SaveReal(udg_hash, h, 8, x)
    SaveReal(udg_hash, h, 9, y)
    SaveReal(udg_hash, h, $A, damage)
    SavePlayerHandle(udg_hash, h, $B, p)
    TimerStart(t, .04, true, function Trig_Thundercloud_move_Actions)
    RemoveLocation(loc)
endfunction

function Trig_Thundercloud_Conditions returns boolean
    return GetSpellAbilityId() == 'A07N'
endfunction

function InitTrig_Thundercloud
    integer index = 0
    gg_trg_Thundercloud = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Thundercloud, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Thundercloud, Condition(function Trig_Thundercloud_Conditions))
    TriggerAddAction(gg_trg_Thundercloud, function Trig_Thundercloud_Actions)
endfunction

function Trig_Thundercloud_lightning2_Actions
    timer tl = GetExpiredTimer()
    integer hl = GetHandleId(tl)
    integer lop = 0
    lightning l
    loop
        exitwhen lop > 5
        l = LoadLightningHandle(udg_hash, hl, lop)
        DestroyLightning(l)
        l = null
        lop = lop + 1
    endloop
    FlushChildHashtable(udg_hash, hl)
    DestroyTimer(tl)
endfunction
