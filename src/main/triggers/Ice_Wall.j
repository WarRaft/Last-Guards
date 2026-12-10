trigger gg_trg_Ice_Wall = null

function Trig_Ice_Wall_Periodic_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    integer wait = LoadInteger(udg_hash, h, 2)
    real damage = LoadReal(udg_hash, h, 3)
    group gdamage = CreateGroup()
    group gdamage2 = CreateGroup()
    unit Picked
    player p = GetOwningPlayer(caster)
    effect ef
    integer lopa = 1
    unit dammi
    if wait > 0 then
        wait = wait - 1
        SaveInteger(udg_hash, h, 2, wait)
        loop
            exitwhen lopa > 20
            dammi = LoadUnitHandle(udg_hash, h, $A + lopa)
            GroupEnumUnitsInRange(gdamage, GetUnitX(dammi), GetUnitY(dammi), 140., null)
            GroupAddGroup(gdamage, gdamage2)
            dammi = null
            lopa = lopa + 1
        endloop
        loop
            Picked = FirstOfGroup(gdamage2)
            exitwhen Picked == null
            if GetUnitState(Picked, UNIT_STATE_LIFE) > .405 and IsUnitEnemy(Picked, p) and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
                UnitDamageTarget(caster, Picked, damage / 10., false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
                if wait - wait / $A * $A == 0 then
                    DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Items\\AIob\\AIobSpecialArt.mdl", Picked, "origin"))
                    DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\ZigguratFrostMissile\\ZigguratFrostMissile.mdl", Picked, "chest"))
                endif
                if GetUnitAbilityLevel(Picked, 'B008') <= 0 then
                    dammi = CreateUnit(p, 'h00U', GetUnitX(Picked), GetUnitY(Picked), .0)
                    UnitApplyTimedLife(dammi, 'BTLF', 2.)
                    UnitAddAbility(dammi, 'A03M')
                    IssueTargetOrderById(dammi, $D006B, Picked)
                    dammi = null
                endif
            endif
            if GetUnitState(Picked, UNIT_STATE_LIFE) > .405 and IsUnitType(Picked, UNIT_TYPE_HERO) == false and IsUnitAlly(Picked, p) and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
                if GetUnitAbilityLevel(Picked, 'B009') <= 0 then
                    dammi = CreateUnit(p, 'h00U', GetUnitX(Picked), GetUnitY(Picked), .0)
                    UnitApplyTimedLife(dammi, 'BTLF', 2.)
                    UnitAddAbility(dammi, 'A03I')
                    SetUnitAbilityLevel(dammi, 'A03I', 1)
                    IssueTargetOrderById(dammi, $D0101, Picked)
                    dammi = null
                endif
            endif
            GroupRemoveUnit(gdamage2, Picked)
        endloop
    else
        lopa = 1
        loop
            exitwhen lopa > 20
            dammi = LoadUnitHandle(udg_hash, h, $A + lopa)
            KillUnit(dammi)
            ef = LoadEffectHandle(udg_hash, h, 40 + lopa)
            DestroyEffect(ef)
            dammi = null
            ef = null
            lopa = lopa + 1
        endloop
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    endif
    GroupClear(gdamage)
    DestroyGroup(gdamage)
    GroupClear(gdamage2)
    DestroyGroup(gdamage2)
endfunction

function Trig_Ice_Wall_Actions
    unit caster = GetSpellAbilityUnit()
    location loc
    real xt
    real yt
    unit target = GetSpellTargetUnit()
    real angle
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    integer wait = 'x'
    real damage = 150.
    integer lopa = 1
    integer lopb = 1
    unit dammi
    effect ef
    player p = GetOwningPlayer(caster)
    real random
    if target != null then
        xt = GetUnitX(target)
        yt = GetUnitY(target)
    else
        loc = GetSpellTargetLoc()
        xt = GetLocationX(loc)
        yt = GetLocationY(loc)
    endif
    angle = bj_RADTODEG * Atan2(yt - GetUnitY(caster), xt - GetUnitX(caster))
    xt = xt + 75. * Cos(angle * bj_DEGTORAD)
    yt = yt + 75. * Sin(angle * bj_DEGTORAD)
    angle = angle - 90.
    xt = xt + 500. * Cos(angle * bj_DEGTORAD)
    yt = yt + 500. * Sin(angle * bj_DEGTORAD)
    loop
        exitwhen lopb > 2
        loop
            exitwhen lopa > $A
            random = GetRandomReal(.8, 1.25)
            dammi = CreateUnit(p, 'h00U', xt - (lopa - 1) * 100. * Cos(angle * bj_DEGTORAD), yt - (lopa - 1) * 100. * Sin(angle * bj_DEGTORAD), GetRandomReal(.0, 360.))
            SetUnitScale(dammi, random, random, random)
            ef = AddSpecialEffectTarget("Abilities\\Spells\\Undead\\FreezingBreath\\FreezingBreathTargetArt.mdl", dammi, "origin")
            SaveUnitHandle(udg_hash, h, $A + lopa + $A * (lopb - 1), dammi)
            SaveEffectHandle(udg_hash, h, 40 + lopa + $A * (lopb - 1), ef)
            dammi = null
            ef = null
            lopa = lopa + 1
        endloop
        xt = xt - 150. * Cos((angle + 90.) * bj_DEGTORAD)
        yt = yt - 150. * Sin((angle + 90.) * bj_DEGTORAD)
        lopb = lopb + 1
        lopa = 1
    endloop
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveInteger(udg_hash, h, 2, wait)
    SaveReal(udg_hash, h, 3, damage)
    TimerStart(t, .1, true, function Trig_Ice_Wall_Periodic_Actions)
    RemoveLocation(loc)
endfunction

function Trig_Ice_Wall_Conditions returns boolean
    return GetSpellAbilityId() == 'A03K'
endfunction

function InitTrig_Ice_Wall
    integer index = 0
    gg_trg_Ice_Wall = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Ice_Wall, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Ice_Wall, Condition(function Trig_Ice_Wall_Conditions))
    TriggerAddAction(gg_trg_Ice_Wall, function Trig_Ice_Wall_Actions)
endfunction
