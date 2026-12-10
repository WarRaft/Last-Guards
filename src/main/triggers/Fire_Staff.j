trigger gg_trg_Fire_Staff = null

function Trig_Fire_Staff_Periodic_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 7)
    real damage = LoadReal(udg_hash, h, 8)
    integer wait = LoadInteger(udg_hash, h, 9)
    real angle = LoadReal(udg_hash, h, $A)
    group gdamage = LoadGroupHandle(udg_hash, h, $B)
    real dammiangle = LoadReal(udg_hash, h, $C)
    real anglestep = LoadReal(udg_hash, h, $D)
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
        SaveInteger(udg_hash, h, 9, wait)
        dammiangle = dammiangle - anglestep
        if dammiangle < -45. then
            anglestep = -anglestep
            SaveReal(udg_hash, h, $D, anglestep)
        endif
        if dammiangle > 45. then
            anglestep = -anglestep
            SaveReal(udg_hash, h, $D, anglestep)
        endif
        SaveReal(udg_hash, h, $C, dammiangle)
        dammi = LoadUnitHandle(udg_hash, h, 1)
        xdammi = GetUnitX(dammi) + 15. * Cos((angle + dammiangle) * bj_DEGTORAD)
        ydammi = GetUnitY(dammi) + 15. * Sin((angle + dammiangle) * bj_DEGTORAD)
        SetUnitPosition(dammi, xdammi, ydammi)
        GroupEnumUnitsInRange(gdammi, xdammi, ydammi, 125., null)
        GroupAddGroup(gdammi, g)
        dammiangle = -dammiangle
        dammi = LoadUnitHandle(udg_hash, h, 3)
        xdammi = GetUnitX(dammi) + 15. * Cos((angle + dammiangle) * bj_DEGTORAD)
        ydammi = GetUnitY(dammi) + 15. * Sin((angle + dammiangle) * bj_DEGTORAD)
        SetUnitPosition(dammi, xdammi, ydammi)
        GroupEnumUnitsInRange(gdammi, xdammi, ydammi, 125., null)
        GroupAddGroup(gdammi, g)
        dammi = LoadUnitHandle(udg_hash, h, 2)
        xdammi = GetUnitX(dammi) + 13.2 * Cos(angle * bj_DEGTORAD)
        ydammi = GetUnitY(dammi) + 13.2 * Sin(angle * bj_DEGTORAD)
        SetUnitPosition(dammi, xdammi, ydammi)
        GroupEnumUnitsInRange(gdammi, xdammi, ydammi, 125., null)
        GroupAddGroup(gdammi, g)
        dammi = null
        loop
            Picked = FirstOfGroup(g)
            exitwhen Picked == null
            if IsUnitEnemy(Picked, p) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitInGroup(Picked, gdamage) == false and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and GetUnitTypeId(Picked) != 'h00U' then
                UnitDamageTarget(caster, Picked, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
                dammi = CreateUnit(p, 'h00U', GetUnitX(Picked), GetUnitY(Picked), .0)
                UnitApplyTimedLife(dammi, 'BTLF', 1.)
                UnitAddAbility(dammi, 'A0JK')
                IssueTargetOrderById(dammi, $D02B6, Picked)
                dammi = null
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\RedDragonBreath\\RedDragonMissile.mdl", Picked, "chest"))
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Items\\AIfb\\AIfbSpecialArt.mdl", Picked, "chest"))
                GroupAddUnit(gdamage, Picked)
            endif
            GroupRemoveUnit(g, Picked)
        endloop
        SaveGroupHandle(udg_hash, h, $B, gdamage)
    else
        loop
            exitwhen lopa > 3
            dammi = LoadUnitHandle(udg_hash, h, lopa)
            ef = LoadEffectHandle(udg_hash, h, lopa + 3)
            KillUnit(dammi)
            DestroyEffect(ef)
            lopa = lopa + 1
            dammi = null
            ef = null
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

function Trig_Fire_Staff_Actions
    unit caster = GetSpellAbilityUnit()
    player p = GetOwningPlayer(caster)
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    location loc
    real xt
    real yt
    unit dammi
    effect ef
    real xdammi
    real ydammi
    integer lopa = 1
    group gdamage = CreateGroup()
    real angle
    real dammiangle = -90.
    real damage = 170.
    integer wait = 50
    if GetSpellTargetUnit() == null then
        loc = GetSpellTargetLoc()
        xt = GetLocationX(loc)
        yt = GetLocationY(loc)
        RemoveLocation(loc)
    else
        xt = GetUnitX(GetSpellTargetUnit())
        yt = GetUnitY(GetSpellTargetUnit())
    endif
    angle = bj_RADTODEG * Atan2(yt - y, xt - x)
    loop
        exitwhen lopa > 3
        xdammi = x + 100. * Cos((angle + dammiangle) * bj_DEGTORAD)
        ydammi = y + 100. * Sin((angle + dammiangle) * bj_DEGTORAD)
        dammiangle = dammiangle + 90.
        dammi = CreateUnit(p, 'h00U', xdammi, ydammi, angle)
        UnitAddAbility(dammi, 'Amrf')
        UnitRemoveAbility(dammi, 'Amrf')
        SetUnitFlyHeight(dammi, 50., .0)
        ef = AddSpecialEffectTarget("Effects\\SunfireMissile.mdl", dammi, "chest")
        SaveUnitHandle(udg_hash, h, lopa, dammi)
        SaveEffectHandle(udg_hash, h, lopa + 3, ef)
        lopa = lopa + 1
        dammi = null
        ef = null
    endloop
    SaveUnitHandle(udg_hash, h, 7, caster)
    SaveReal(udg_hash, h, 8, damage)
    SaveInteger(udg_hash, h, 9, wait)
    SaveReal(udg_hash, h, $A, angle)
    SaveGroupHandle(udg_hash, h, $B, gdamage)
    SaveReal(udg_hash, h, $C, 45.)
    SaveReal(udg_hash, h, $D, 3.6)
    TimerStart(t, .03, true, function Trig_Fire_Staff_Periodic_Actions)
endfunction

function Trig_Fire_Staff_Conditions returns boolean
    return GetSpellAbilityId() == 'A0JJ'
endfunction

function InitTrig_Fire_Staff
    integer index = 0
    gg_trg_Fire_Staff = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Fire_Staff, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Fire_Staff, Condition(function Trig_Fire_Staff_Conditions))
    TriggerAddAction(gg_trg_Fire_Staff, function Trig_Fire_Staff_Actions)
endfunction
