trigger gg_trg_Ice_Rain = null

function Trig_Ice_Rain_Filter_Actions returns boolean
    return (GetUnitState(GetFilterUnit(), UNIT_STATE_LIFE) > .405 and IsUnitEnemy(GetFilterUnit(), udg_Temp_Player[1]) and IsUnitType(GetFilterUnit(), UNIT_TYPE_STRUCTURE) == false and IsUnitType(GetFilterUnit(), UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(GetFilterUnit()) != 'h00U') != null
endfunction

function Trig_Ice_Rain_Periodic_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    integer wait = LoadInteger(udg_hash, h, 2)
    real damage = LoadReal(udg_hash, h, 3)
    real xt = LoadReal(udg_hash, h, 4)
    real yt = LoadReal(udg_hash, h, 5)
    real angle = LoadReal(udg_hash, h, 6)
    group gmissile = LoadGroupHandle(udg_hash, h, 7)
    integer waitcreate = LoadInteger(udg_hash, h, 8)
    group gmissile2 = CreateGroup()
    group gdamage
    group gdamage2 = CreateGroup()
    unit Picked
    unit Picked2
    unit missile
    real xmissile
    real ymissile
    integer hmissile
    integer missileflywait
    real anglemissile
    player p = GetOwningPlayer(caster)
    effect ef
    boolean stop
    integer order = GetUnitCurrentOrder(caster)
    integer orderId
    orderId = $D010D
    if orderId == 0 then
        orderId = UnitId("rainofchaos")
    endif
    if order == orderId and wait > 0 then
        wait = wait - 1
        SaveInteger(udg_hash, h, 2, wait)
        udg_Temp_Player[1] = p
        if waitcreate > 0 then
            waitcreate = waitcreate - 1
            SaveInteger(udg_hash, h, 8, waitcreate)
            xmissile = xt + GetRandomReal(-300., 300.) * Cos((angle - 90.) * bj_DEGTORAD)
            ymissile = yt + GetRandomReal(-300., 300.) * Sin((angle - 90.) * bj_DEGTORAD)
            anglemissile = angle + GetRandomReal(-30., 30.)
            missile = CreateUnit(p, 'h00U', xmissile, ymissile, anglemissile)
            ef = AddSpecialEffectTarget("Abilities\\Spells\\Other\\FrostBolt\\FrostBoltMissile.mdl", missile, "chest")
            UnitAddAbility(missile, 'Amrf')
            UnitRemoveAbility(missile, 'Amrf')
            SetUnitFlyHeight(missile, 50., .0)
            hmissile = GetHandleId(missile)
            SaveInteger(udg_hash, hmissile, 1, 0)
            SaveEffectHandle(udg_hash, hmissile, 2, ef)
            SaveStr(udg_hash, hmissile, 3, "Im missile")
            GroupAddUnit(gmissile, missile)
            SaveGroupHandle(udg_hash, h, 7, gmissile)
            missile = null
            ef = null
        endif
        GroupAddGroup(gmissile, gmissile2)
        loop
            missile = FirstOfGroup(gmissile2)
            exitwhen missile == null
            anglemissile = GetUnitFacing(missile)
            xmissile = GetUnitX(missile) + 36. * Cos(anglemissile * bj_DEGTORAD)
            ymissile = GetUnitY(missile) + 36. * Sin(anglemissile * bj_DEGTORAD)
            gdamage = CreateGroup()
            GroupEnumUnitsInRange(gdamage, xmissile, ymissile, 100., Filter(function Trig_Ice_Rain_Filter_Actions))
            GroupAddGroup(gdamage, gdamage2)
            GroupClear(gdamage)
            DestroyGroup(gdamage)
            gdamage = null
            if IsTerrainPathable(xmissile, ymissile, PATHING_TYPE_FLYABILITY) == false then
                SetUnitPosition(missile, xmissile, ymissile)
            endif
            hmissile = GetHandleId(missile)
            missileflywait = LoadInteger(udg_hash, hmissile, 1)
            if missileflywait >= 30 then
                KillUnit(missile)
                GroupRemoveUnit(gmissile, missile)
                SaveGroupHandle(udg_hash, h, 7, gmissile)
                ef = LoadEffectHandle(udg_hash, hmissile, 2)
                DestroyEffect(ef)
                FlushChildHashtable(udg_hash, hmissile)
                ef = null
                missile = null
            else
                SaveInteger(udg_hash, hmissile, 1, missileflywait + 1)
            endif
            GroupRemoveUnit(gmissile2, missile)
        endloop
        loop
            Picked = FirstOfGroup(gdamage2)
            exitwhen Picked == null
            gdamage = CreateGroup()
            GroupEnumUnitsInRange(gdamage, GetUnitX(Picked), GetUnitY(Picked), 100., null)
            stop = false
            loop
                Picked2 = FirstOfGroup(gdamage)
                exitwhen Picked2 == null or stop
                if GetUnitState(Picked2, UNIT_STATE_LIFE) > .405 and GetOwningPlayer(Picked2) == p and GetUnitTypeId(Picked2) == 'h00U' and LoadStr(udg_hash, GetHandleId(Picked2), 3) == "Im missile" then
                    hmissile = GetHandleId(Picked2)
                    DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Items\\AIob\\AIobSpecialArt.mdl", Picked, "origin"))
                    DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\ZigguratFrostMissile\\ZigguratFrostMissile.mdl", Picked, "chest"))
                    UnitDamageTarget(caster, Picked, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
                    StunUnitTimed(Picked, .66)
                    missile = Picked2
                    KillUnit(missile)
                    GroupRemoveUnit(gmissile, missile)
                    SaveGroupHandle(udg_hash, h, 7, gmissile)
                    ef = LoadEffectHandle(udg_hash, hmissile, 2)
                    DestroyEffect(ef)
                    FlushChildHashtable(udg_hash, hmissile)
                    ef = null
                    missile = null
                    stop = true
                endif
                GroupRemoveUnit(gdamage, Picked2)
            endloop
            GroupClear(gdamage)
            DestroyGroup(gdamage)
            gdamage = null
            GroupRemoveUnit(gdamage2, Picked)
        endloop
    else
        if wait > 0 then
            loop
                missile = FirstOfGroup(gmissile)
                exitwhen missile == null
                KillUnit(missile)
                hmissile = GetHandleId(missile)
                ef = LoadEffectHandle(udg_hash, hmissile, 2)
                DestroyEffect(ef)
                FlushChildHashtable(udg_hash, hmissile)
                ef = null
                GroupRemoveUnit(gmissile, missile)
                missile = null
            endloop
        endif
        GroupClear(gmissile)
        DestroyGroup(gmissile)
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    endif
    GroupClear(gmissile2)
    DestroyGroup(gmissile2)
    GroupClear(gdamage2)
    DestroyGroup(gdamage2)
endfunction

function Trig_Ice_Rain_Actions
    unit caster = GetSpellAbilityUnit()
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    location loc
    real xt
    real yt
    real xpoint
    real ypoint
    unit target = GetSpellTargetUnit()
    real angle
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    integer wait = $AF
    integer waitcreate = $91
    real damage = 150.
    group gmissile = CreateGroup()
    if target != null then
        xt = GetUnitX(target)
        yt = GetUnitY(target)
    else
        loc = GetSpellTargetLoc()
        xt = GetLocationX(loc)
        yt = GetLocationY(loc)
    endif
    angle = bj_RADTODEG * Atan2(yt - GetUnitY(caster), xt - GetUnitX(caster))
    xpoint = x - 300. * Cos(angle * bj_DEGTORAD)
    ypoint = y - 300. * Sin(angle * bj_DEGTORAD)
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveInteger(udg_hash, h, 2, wait)
    SaveReal(udg_hash, h, 3, damage)
    SaveReal(udg_hash, h, 4, xpoint)
    SaveReal(udg_hash, h, 5, ypoint)
    SaveReal(udg_hash, h, 6, angle)
    SaveGroupHandle(udg_hash, h, 7, gmissile)
    SaveInteger(udg_hash, h, 8, waitcreate)
    TimerStart(t, .04, true, function Trig_Ice_Rain_Periodic_Actions)
    RemoveLocation(loc)
endfunction

function Trig_Ice_Rain_Conditions returns boolean
    return GetSpellAbilityId() == 'A043'
endfunction

function InitTrig_Ice_Rain
    integer index = 0
    gg_trg_Ice_Rain = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Ice_Rain, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Ice_Rain, Condition(function Trig_Ice_Rain_Conditions))
    TriggerAddAction(gg_trg_Ice_Rain, function Trig_Ice_Rain_Actions)
endfunction
