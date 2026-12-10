trigger gg_trg_Fire_Circle = null

function Trig_Fire_Circle_Periodic_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    real x = LoadReal(udg_hash, h, 2)
    real y = LoadReal(udg_hash, h, 3)
    real angle = LoadReal(udg_hash, h, 4)
    integer waitcreate = LoadInteger(udg_hash, h, 6)
    integer wait = LoadInteger(udg_hash, h, 7)
    real damage = LoadReal(udg_hash, h, 8)
    integer counter = LoadInteger(udg_hash, h, 9)
    group gdamage = CreateGroup()
    group gdamage2 = CreateGroup()
    unit Picked
    player p = GetOwningPlayer(caster)
    effect ef
    integer lopa
    real xnew
    real ynew
    real xcheck
    real ycheck
    if waitcreate > 0 then
        waitcreate = waitcreate - 1
        SaveInteger(udg_hash, h, 6, waitcreate)
        xcheck = x + 500. * Cos(angle + (40 - waitcreate) * 9. * bj_DEGTORAD)
        ycheck = y + 500. * Sin(angle + (40 - waitcreate) * 9. * bj_DEGTORAD)
        if waitcreate - waitcreate / 2 * 2 == 0 and IsTerrainPathable(xcheck, ycheck, PATHING_TYPE_FLYABILITY) == false then
            counter = counter + 1
            ef = AddSpecialEffect("Doodads\\Cinematic\\TownBurningFireEmitter\\TownBurningFireEmitter.mdl", xcheck, ycheck)
            SaveEffectHandle(udg_hash, h, counter, ef)
            ef = null
            SaveInteger(udg_hash, h, 9, counter)
        endif
    endif
    if wait > 0 then
        wait = wait - 1
        SaveInteger(udg_hash, h, 7, wait)
        lopa = $A
        loop
            exitwhen lopa > counter
            xnew = x + 500. * Cos(angle + lopa * 18. * bj_DEGTORAD)
            ynew = y + 500. * Sin(angle + lopa * 18. * bj_DEGTORAD)
            GroupEnumUnitsInRange(gdamage, xnew, ynew, 150., null)
            GroupAddGroup(gdamage, gdamage2)
            lopa = lopa + 1
        endloop
        loop
            Picked = FirstOfGroup(gdamage2)
            exitwhen Picked == null
            if GetUnitState(Picked, UNIT_STATE_LIFE) > .405 and IsUnitEnemy(Picked, p) and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
                UnitDamageTarget(caster, Picked, damage / 25., false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
                if wait - wait / $F * $F == 0 then
                    DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Human\\FlameStrike\\FlameStrikeEmbers.mdl", Picked, "origin"))
                    DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Human\\FlameStrike\\FlameStrikeEmbers.mdl", Picked, "chest"))
                endif
            endif
            GroupRemoveUnit(gdamage2, Picked)
        endloop
    else
        lopa = $A
        loop
            exitwhen lopa > counter
            ef = LoadEffectHandle(udg_hash, h, lopa)
            DestroyEffect(ef)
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

function Trig_Fire_Circle_Actions
    unit caster = GetSpellAbilityUnit()
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    real angle = GetUnitFacing(caster)
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    integer waitcreate = 20 * 2
    integer wait = 390
    integer counter = 9
    real damage = 40. + 20. * CountPlayersInForceBJ(udg_IGRAET)
    TimerStart(t, .04, true, function Trig_Fire_Circle_Periodic_Actions)
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveReal(udg_hash, h, 2, x)
    SaveReal(udg_hash, h, 3, y)
    SaveReal(udg_hash, h, 4, angle)
    SaveInteger(udg_hash, h, 6, waitcreate)
    SaveInteger(udg_hash, h, 7, wait)
    SaveReal(udg_hash, h, 8, damage)
    SaveInteger(udg_hash, h, 9, counter)
endfunction

function Trig_Fire_Circle_Conditions returns boolean
    return GetSpellAbilityId() == 'A004'
endfunction

function InitTrig_Fire_Circle
    integer index = 0
    gg_trg_Fire_Circle = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Fire_Circle, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Fire_Circle, Condition(function Trig_Fire_Circle_Conditions))
    TriggerAddAction(gg_trg_Fire_Circle, function Trig_Fire_Circle_Actions)
endfunction
