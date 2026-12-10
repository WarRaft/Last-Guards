trigger gg_trg_Archimagus_Staff = null

function Trig_Archimagus_Staff_Periodic_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 20)
    real damage = LoadReal(udg_hash, h, 21)
    integer wait = LoadInteger(udg_hash, h, 22)
    group gdamage = LoadGroupHandle(udg_hash, h, 24)
    real dammiangle = LoadReal(udg_hash, h, 25)
    real dist = LoadReal(udg_hash, h, 27)
    real xt = LoadReal(udg_hash, h, 28)
    real yt = LoadReal(udg_hash, h, 29)
    player p = GetOwningPlayer(caster)
    group gdammi = CreateGroup()
    group g = CreateGroup()
    real xdammi
    real ydammi
    unit Picked
    unit dammi
    integer lopa = 1
    effect ef
    if wait > 0 then
        wait = wait - 1
        SaveInteger(udg_hash, h, 22, wait)
        dammiangle = dammiangle + 7.2
        dist = dist - 5.5
        SaveReal(udg_hash, h, 25, dammiangle)
        SaveReal(udg_hash, h, 27, dist)
        loop
            exitwhen lopa > 5
            dammi = LoadUnitHandle(udg_hash, h, lopa)
            xdammi = xt + dist * Cos((dammiangle + 72. * (lopa - 1)) * bj_DEGTORAD)
            ydammi = yt + dist * Sin((dammiangle + 72. * (lopa - 1)) * bj_DEGTORAD)
            SetUnitPosition(dammi, xdammi, ydammi)
            SetUnitFacing(dammi, dammiangle + 72. * (lopa - 1))
            GroupEnumUnitsInRange(gdammi, xdammi, ydammi, 100., null)
            GroupAddGroup(gdammi, g)
            lopa = lopa + 1
            dammi = null
            ef = null
        endloop
        loop
            Picked = FirstOfGroup(g)
            exitwhen Picked == null
            if IsUnitAlly(Picked, p) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitInGroup(Picked, gdamage) == false and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and GetUnitTypeId(Picked) != 'h00U' then
                SetUnitState(Picked, UNIT_STATE_MANA, GetUnitState(Picked, UNIT_STATE_MANA) + 125.)
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Undead\\ReplenishMana\\ReplenishManaCaster.mdl", Picked, "origin"))
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Items\\AIma\\AImaTarget.mdl", Picked, "origin"))
                GroupAddUnit(gdamage, Picked)
            endif
            GroupRemoveUnit(g, Picked)
        endloop
        SaveGroupHandle(udg_hash, h, 24, gdamage)
    else
        loop
            exitwhen lopa > 5
            dammi = LoadUnitHandle(udg_hash, h, lopa)
            ef = LoadEffectHandle(udg_hash, h, lopa + 5)
            KillUnit(dammi)
            DestroyEffect(ef)
            lopa = lopa + 1
            dammi = null
            ef = null
        endloop
        GroupEnumUnitsInRange(g, xt, yt, 275., null)
        dammi = CreateUnit(p, 'h00U', xt, yt, .0)
        SetUnitScale(dammi, 4., 4., 1.)
        DestroyEffect(AddSpecialEffectTarget("Effects\\Fireworksblue.mdl", dammi, "chest"))
        DestroyEffect(AddSpecialEffectTarget("Effects\\Fireworksblue.mdl", dammi, "chest"))
        DestroyEffect(AddSpecialEffect("Objects\\Spawnmodels\\NightElf\\NEDeathMedium\\NEDeath.mdl", xt, yt))
        DestroyEffect(AddSpecialEffect("Effects\\MagicStomp.mdl", xt, yt))
        loop
            Picked = FirstOfGroup(g)
            exitwhen Picked == null
            if IsUnitEnemy(Picked, p) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and GetUnitTypeId(Picked) != 'h00U' then
                UnitDamageTarget(caster, Picked, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
                DestroyEffect(AddSpecialEffectTarget("Effects\\Fireworksblue.mdl", Picked, "chest"))
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Human\\ManaFlare\\ManaFlareBoltImpact.mdl", Picked, "origin"))
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\DragonHawkMissile\\DragonHawkMissile.mdl", Picked, "chest"))
            endif
            GroupRemoveUnit(g, Picked)
        endloop
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
        GroupClear(gdamage)
        DestroyGroup(gdamage)
    endif
    GroupClear(gdammi)
    DestroyGroup(gdammi)
    GroupClear(g)
    DestroyGroup(g)
endfunction

function Trig_Archimagus_Staff_Actions
    unit caster = GetSpellAbilityUnit()
    player p = GetOwningPlayer(caster)
    location loc = GetSpellTargetLoc()
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    real xt = GetLocationX(loc)
    real yt = GetLocationY(loc)
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    unit dammi
    effect ef
    real xdammi
    real ydammi
    integer lopa = 1
    group gdamage = CreateGroup()
    real angle
    real dammiangle = -72.
    real damage = 100. + GetHeroInt(caster, true) * 1.75
    integer wait = 50
    angle = bj_RADTODEG * Atan2(yt - y, xt - x)
    loop
        exitwhen lopa > 5
        xdammi = xt + 275. * Cos((angle + dammiangle) * bj_DEGTORAD)
        ydammi = yt + 275. * Sin((angle + dammiangle) * bj_DEGTORAD)
        dammiangle = dammiangle + 72.
        dammi = CreateUnit(p, 'h00U', xdammi, ydammi, dammiangle)
        UnitAddAbility(dammi, 'Amrf')
        UnitRemoveAbility(dammi, 'Amrf')
        SetUnitFlyHeight(dammi, 50., .0)
        ef = AddSpecialEffectTarget("Effects\\Magic Missile.mdl", dammi, "chest")
        SaveUnitHandle(udg_hash, h, lopa, dammi)
        SaveEffectHandle(udg_hash, h, lopa + 5, ef)
        lopa = lopa + 1
        dammi = null
        ef = null
    endloop
    SaveUnitHandle(udg_hash, h, 20, caster)
    SaveReal(udg_hash, h, 21, damage)
    SaveInteger(udg_hash, h, 22, wait)
    SaveReal(udg_hash, h, 23, angle)
    SaveGroupHandle(udg_hash, h, 24, gdamage)
    SaveReal(udg_hash, h, 25, .0)
    SaveReal(udg_hash, h, 27, 275.)
    SaveReal(udg_hash, h, 28, xt)
    SaveReal(udg_hash, h, 29, yt)
    TimerStart(t, .03, true, function Trig_Archimagus_Staff_Periodic_Actions)
    RemoveLocation(loc)
endfunction

function Trig_Archimagus_Staff_Conditions returns boolean
    return GetSpellAbilityId() == 'A0L1'
endfunction

function InitTrig_Archimagus_Staff
    integer index = 0
    gg_trg_Archimagus_Staff = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Archimagus_Staff, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Archimagus_Staff, Condition(function Trig_Archimagus_Staff_Conditions))
    TriggerAddAction(gg_trg_Archimagus_Staff, function Trig_Archimagus_Staff_Actions)
endfunction
