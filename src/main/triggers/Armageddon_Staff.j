trigger gg_trg_Armageddon_Staff = null

function Trig_Armageddon_Staff_Periodic_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 37)
    real damage = LoadReal(udg_hash, h, 38)
    integer wait = LoadInteger(udg_hash, h, 39)
    real angle = LoadReal(udg_hash, h, 40)
    group gdamage = LoadGroupHandle(udg_hash, h, 41)
    player p = GetOwningPlayer(caster)
    group gdammi = CreateGroup()
    group g = CreateGroup()
    real dammiangle
    real xdammi
    real ydammi
    unit Picked
    unit dammi
    integer lopa = 1
    effect ef
    real anglestep
    if wait > 0 then
        wait = wait - 1
        SaveInteger(udg_hash, h, 39, wait)
        loop
            exitwhen lopa > $A
            dammi = LoadUnitHandle(udg_hash, h, lopa)
            dammiangle = LoadReal(udg_hash, h, lopa + 20)
            anglestep = LoadReal(udg_hash, h, lopa + 50)
            if dammiangle < -45. then
                anglestep = -anglestep
                SaveReal(udg_hash, h, lopa + 50, anglestep)
            endif
            if dammiangle > 45. then
                anglestep = -anglestep
                SaveReal(udg_hash, h, lopa + 50, anglestep)
            endif
            dammiangle = dammiangle + anglestep
            xdammi = GetUnitX(dammi) + 16. * Cos((angle + dammiangle) * bj_DEGTORAD)
            ydammi = GetUnitY(dammi) + 16. * Sin((angle + dammiangle) * bj_DEGTORAD)
            SetUnitPosition(dammi, xdammi, ydammi)
            SetUnitFacing(dammi, angle + dammiangle)
            GroupEnumUnitsInRange(gdammi, xdammi, ydammi, 125., null)
            GroupAddGroup(gdammi, g)
            SaveReal(udg_hash, h, lopa + 20, dammiangle)
            dammi = null
            lopa = lopa + 1
        endloop
        loop
            Picked = FirstOfGroup(g)
            exitwhen Picked == null
            if IsUnitEnemy(Picked, p) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitInGroup(Picked, gdamage) == false and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and GetUnitTypeId(Picked) != 'h00U' then
                UnitDamageTarget(caster, Picked, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
                dammi = CreateUnit(p, 'h00U', GetUnitX(Picked), GetUnitY(Picked), .0)
                UnitApplyTimedLife(dammi, 'BTLF', 1.)
                UnitAddAbility(dammi, 'A0NE')
                IssueTargetOrderById(dammi, $D02B6, Picked)
                dammi = null
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\RedDragonBreath\\RedDragonMissile.mdl", Picked, "chest"))
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Items\\AIfb\\AIfbSpecialArt.mdl", Picked, "chest"))
                GroupAddUnit(gdamage, Picked)
            endif
            GroupRemoveUnit(g, Picked)
        endloop
        SaveGroupHandle(udg_hash, h, 41, gdamage)
    else
        loop
            exitwhen lopa > $A
            dammi = LoadUnitHandle(udg_hash, h, lopa)
            ef = LoadEffectHandle(udg_hash, h, lopa + $A)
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

function Trig_Armageddon_Staff_Actions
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
    integer count = $A
    real damage = 335. + GetHeroInt(caster, true)
    integer wait = 50
    real dammidist = -300.
    real dammiangle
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
        exitwhen lopa > count
        dammiangle = GetRandomReal(-45., 45.)
        xdammi = x + dammidist * Cos((angle - 90.) * bj_DEGTORAD)
        ydammi = y + dammidist * Sin((angle - 90.) * bj_DEGTORAD)
        dammi = CreateUnit(p, 'h00U', xdammi, ydammi, dammiangle)
        UnitAddAbility(dammi, 'Amrf')
        UnitRemoveAbility(dammi, 'Amrf')
        SetUnitFlyHeight(dammi, 50., .0)
        ef = AddSpecialEffectTarget("Effects\\SunfireMissile.mdl", dammi, "chest")
        SaveUnitHandle(udg_hash, h, lopa, dammi)
        SaveEffectHandle(udg_hash, h, lopa + $A, ef)
        SaveReal(udg_hash, h, lopa + 20, dammiangle)
        SaveReal(udg_hash, h, lopa + 50, 3.6)
        dammidist = dammidist + 70.
        lopa = lopa + 1
        dammi = null
        ef = null
    endloop
    SaveUnitHandle(udg_hash, h, 37, caster)
    SaveReal(udg_hash, h, 38, damage)
    SaveInteger(udg_hash, h, 39, wait)
    SaveReal(udg_hash, h, 40, angle)
    SaveGroupHandle(udg_hash, h, 41, gdamage)
    TimerStart(t, .03, true, function Trig_Armageddon_Staff_Periodic_Actions)
endfunction

function Trig_Armageddon_Staff_Conditions returns boolean
    return GetSpellAbilityId() == 'A0NC'
endfunction

function InitTrig_Armageddon_Staff
    integer index = 0
    gg_trg_Armageddon_Staff = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Armageddon_Staff, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Armageddon_Staff, Condition(function Trig_Armageddon_Staff_Conditions))
    TriggerAddAction(gg_trg_Armageddon_Staff, function Trig_Armageddon_Staff_Actions)
endfunction
