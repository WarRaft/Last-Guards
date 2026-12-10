trigger gg_trg_Storm = null

function Trig_Thundercloud2_move_Actions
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
        TimerStart(tl, .6, false, function Trig_Thundercloud_lightning2_Actions)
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

function Trig_Storm_periodic_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    real x = LoadReal(udg_hash, h, 2)
    real y = LoadReal(udg_hash, h, 3)
    integer lvl = LoadInteger(udg_hash, h, 5)
    integer order = GetUnitCurrentOrder(caster)
    integer lvlult = GetUnitAbilityLevel(caster, 'A07P')
    integer lvlultup = GetUnitAbilityLevel(caster, 'A0Q6')
    real px
    real py
    integer orderId
    unit cloud
    player p
    real damage
    real angle
    effect efcloud
    location loc
    timer t2
    integer h2
    orderId = $D0278
    if orderId == 0 then
        orderId = UnitId("channel")
    endif
    if order == orderId and lvl > 0 then
        t2 = CreateTimer()
        h2 = GetHandleId(t2)
        p = GetOwningPlayer(caster)
        if lvlult > 0 then
            damage = (.12 * lvlult + 1.) * (5. + 25. * lvl + (.1 + .05 * lvl) * GetHeroInt(caster, true))
        endif
        if lvlultup > 0 then
            damage = (.17 * lvlultup + 1.) * (5. + 25. * lvl + (.1 + .05 * lvl) * GetHeroInt(caster, true))
        endif
        angle = GetRandomReal(.0, 360.)
        px = x + GetRandomReal(200., 400.) * Cos(angle * bj_DEGTORAD)
        py = y + GetRandomReal(200., 400.) * Sin(angle * bj_DEGTORAD)
        cloud = CreateUnit(GetOwningPlayer(caster), 'h00U', px, py, .0)
        efcloud = AddSpecialEffectTarget("war3mapImported\\OutlandStorm.mdx", cloud, "origin")
        UnitAddAbility(cloud, 'Amrf')
        UnitRemoveAbility(cloud, 'Amrf')
        loc = Location(px, py)
        SetUnitFlyHeight(cloud, 350. + GetLocationZ(loc), .0)
        SetUnitScale(cloud, 1.35, 1.35, 1.35)
        SetUnitPosition(cloud, px, py)
        SaveUnitHandle(udg_hash, h2, 1, cloud)
        SaveReal(udg_hash, h2, 2, px)
        SaveReal(udg_hash, h2, 3, py)
        SaveReal(udg_hash, h2, 4, angle)
        SaveInteger(udg_hash, h2, 5, 0)
        SaveEffectHandle(udg_hash, h2, 6, efcloud)
        SaveUnitHandle(udg_hash, h2, 7, caster)
        SaveReal(udg_hash, h2, 8, px)
        SaveReal(udg_hash, h2, 9, py)
        SaveReal(udg_hash, h2, $A, damage)
        SavePlayerHandle(udg_hash, h2, $B, p)
        TimerStart(t2, .04, true, function Trig_Thundercloud2_move_Actions)
        caster = null
        RemoveLocation(loc)
        DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Orc\\Purge\\PurgeBuffTarget.mdl", caster, "origin"))
        DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\Bolt\\BoltImpact.mdl", caster, "origin"))
        DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Orc\\LightningBolt\\LightningBoltMissile.mdl", caster, "overhead"))
        DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Orc\\LightningShield\\LightningShieldTarget.mdl", caster, "origin"))
        DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\FarseerMissile\\FarseerMissile.mdl", caster, "chest"))
        DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\FarseerMissile\\FarseerMissile.mdl", caster, "hand,right"))
        DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\FarseerMissile\\FarseerMissile.mdl", caster, "weapon"))
    else
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
        RemoveUnit(LoadUnitHandle(udg_hash, GetHandleId(caster), 'u'))
    endif
endfunction

function Trig_Storm_Actions
    unit caster = GetSpellAbilityUnit()
    integer lvl = GetUnitAbilityLevel(caster, 'A07N')
    integer lvlult = GetUnitAbilityLevel(caster, 'A07P')
    integer lvlultup = GetUnitAbilityLevel(caster, 'A0Q6')
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveReal(udg_hash, h, 2, x)
    SaveReal(udg_hash, h, 3, y)
    SaveInteger(udg_hash, h, 5, lvl)
    if lvlult > 0 then
        AddProgressBar(caster, 240. + 3. * lvlult, .9 + .1 * lvl, .5 * 3 * lvlult, false, true, 'u', $96, $96, $AF)
    endif
    if lvlultup > 0 then
        AddProgressBar(caster, 240. + 3. * lvlultup, .9 + .1 * lvl, .5 * 4 * lvlultup, false, true, 'u', $96, $96, $AF)
    endif
    TimerStart(t, .5, true, function Trig_Storm_periodic_Actions)
endfunction

function Trig_Storm_Conditions returns boolean
    return GetSpellAbilityId() == 'A07P' or GetSpellAbilityId() == 'A0Q6'
endfunction

function InitTrig_Storm
    integer index = 0
    gg_trg_Storm = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Storm, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Storm, Condition(function Trig_Storm_Conditions))
    TriggerAddAction(gg_trg_Storm, function Trig_Storm_Actions)
endfunction
