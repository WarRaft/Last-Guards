trigger gg_trg_Opening_Streams = null

function Trig_Opening_Streams_Destructables
    KillDestructable(GetEnumDestructable())
endfunction

function Trig_Opening_Streams_unit_Actions
    timer tu = GetExpiredTimer()
    integer ht = GetHandleId(tu)
    unit pilot = LoadUnitHandle(udg_hash, ht, 1)
    real dist = LoadReal(udg_hash, ht, 2)
    real speed = LoadReal(udg_hash, ht, 3)
    real angleu = LoadReal(udg_hash, ht, 4)
    real waitu = LoadReal(udg_hash, ht, 5)
    real waitucheck = LoadReal(udg_hash, ht, 6)
    unit caster = LoadUnitHandle(udg_hash, ht, 7)
    real damage = LoadReal(udg_hash, ht, 8)
    real x = GetUnitX(pilot) + speed * Cos(angleu * bj_DEGTORAD)
    real y = GetUnitY(pilot) + speed * Sin(angleu * bj_DEGTORAD)
    rect r
    if waitu > 0 then
        waitu = waitu - 1
        SaveReal(udg_hash, ht, 5, waitu)
        if IsTerrainPathable(x, y, PATHING_TYPE_FLYABILITY) == false and GetTerrainCliffLevel(x, y) == GetTerrainCliffLevel(GetUnitX(pilot), GetUnitY(pilot)) then
            SetUnitX(pilot, x)
            SetUnitY(pilot, y)
        endif
        if waitu <= waitucheck then
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Other\\CrushingWave\\CrushingWaveDamage.mdl", pilot, "chest"))
            SetUnitFlyHeight(pilot, 0, 2 * (dist + 50))
        endif
    else
        r = Rect(x - 175., y - 175., x + 175., y + 175.)
        EnumDestructablesInRect(r, null, function Trig_Opening_Streams_Destructables)
        UnitDamageTarget(caster, pilot, damage / 2, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
        DestroyEffect(AddSpecialEffectTarget("Objects\\Spawnmodels\\Human\\HumanBlood\\HumanBloodFootman.mdl", pilot, "origin"))
        SetUnitPathing(pilot, true)
        RemoveRect(r)
        FlushChildHashtable(udg_hash, ht)
        DestroyTimer(tu)
    endif
endfunction

function Trig_Opening_Streams_periodic_Actions
    timer tper = GetExpiredTimer()
    integer hper = GetHandleId(tper)
    unit caster = LoadUnitHandle(udg_hash, hper, 1)
    real xloc = LoadReal(udg_hash, hper, 2)
    real yloc = LoadReal(udg_hash, hper, 3)
    integer wait = LoadInteger(udg_hash, hper, 4)
    real damage = LoadReal(udg_hash, hper, 5)
    real angle = 10. * wait
    unit array water
    integer lop = 1
    effect ef
    real x
    real y
    timer tu
    integer ht
    group g
    unit Picked
    real dist
    real angleu
    real speed
    real waitu
    if wait < 50 then
        loop
            exitwhen lop > 18
            x = xloc + (350. - wait * 5.) * Cos(angle * bj_DEGTORAD)
            y = yloc + (350. - wait * 5.) * Sin(angle * bj_DEGTORAD)
            if IsTerrainPathable(x, y, PATHING_TYPE_FLYABILITY) == false then
                water[lop] = LoadUnitHandle(udg_hash, hper, 5 + lop)
                SetUnitPosition(water[lop], x, y)
            endif
            angle = angle + 20.
            lop = lop + 1
            water[lop] = null
        endloop
        wait = wait + 1
        SaveInteger(udg_hash, hper, 4, wait)
    else
        angle = 72.
        loop
            lop = lop + 1
            exitwhen lop > 6
            x = xloc + 125. * Cos(angle * bj_DEGTORAD)
            y = yloc + 125. * Sin(angle * bj_DEGTORAD)
            DestroyEffect(AddSpecialEffect("Objects\\Spawnmodels\\Naga\\NagaDeath\\NagaDeath.mdl", x, y))
            DestroyEffect(AddSpecialEffect("war3mapImported\\AquaSpike.mdx", x, y))
            angle = angle + 72.
        endloop
        lop = 1
        loop
            exitwhen lop > 18
            water[lop] = LoadUnitHandle(udg_hash, hper, 5 + lop)
            ef = LoadEffectHandle(udg_hash, GetHandleId(water[lop]), 1)
            DestroyEffect(ef)
            FlushChildHashtable(udg_hash, GetHandleId(water[lop]))
            UnitApplyTimedLife(water[lop], 'BTLF', .5)
            KillUnit(water[lop])
            water[lop] = null
            ef = null
            lop = lop + 1
        endloop
        g = CreateGroup()
        GroupEnumUnitsInRange(g, xloc, yloc, 350., null)
        loop
            Picked = FirstOfGroup(g)
            exitwhen Picked == null
            if IsUnitEnemy(Picked, GetOwningPlayer(caster)) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_GROUND) and GetUnitTypeId(Picked) != 'h00U' then
                tu = CreateTimer()
                ht = GetHandleId(tu)
                UnitAddAbility(Picked, 'Amrf')
                UnitRemoveAbility(Picked, 'Amrf')
                SetUnitPathing(Picked, false)
                dist = 300. - SquareRoot((GetUnitX(Picked) - xloc) * (GetUnitX(Picked) - xloc) + (GetUnitY(Picked) - yloc) * (GetUnitY(Picked) - yloc))
                speed = 2 * dist / 80. + 3.125
                angleu = bj_RADTODEG * Atan2(GetUnitY(Picked) - yloc, GetUnitX(Picked) - xloc)
                waitu = (2 * dist + 50.) / (speed * 2)
                SetUnitFlyHeight(Picked, dist + 50, 2 * (dist + 50))
                SaveUnitHandle(udg_hash, ht, 1, Picked)
                SaveReal(udg_hash, ht, 2, dist)
                SaveReal(udg_hash, ht, 3, speed)
                SaveReal(udg_hash, ht, 4, angleu)
                SaveReal(udg_hash, ht, 5, waitu)
                SaveReal(udg_hash, ht, 6, waitu / 2)
                SaveUnitHandle(udg_hash, ht, 7, caster)
                SaveReal(udg_hash, ht, 8, damage)
                UnitDamageTarget(caster, Picked, damage / 2, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Other\\CrushingWave\\CrushingWaveDamage.mdl", Picked, "chest"))
                TimerStart(tu, .025, true, function Trig_Opening_Streams_unit_Actions)
                tu = null
            endif
            GroupRemoveUnit(g, Picked)
        endloop
        FlushChildHashtable(udg_hash, hper)
        DestroyTimer(tper)
    endif
    wait = wait + 1
    SaveInteger(udg_hash, hper, 4, wait)
    DestroyGroup(g)
endfunction

function Trig_Opening_Streams_Actions
    unit caster = GetSpellAbilityUnit()
    player p = GetOwningPlayer(caster)
    location loc = GetSpellTargetLoc()
    real xloc = GetLocationX(loc)
    real yloc = GetLocationY(loc)
    real angle = .0
    integer wait = 0
    unit array water
    integer lop = 1
    real x
    real y
    timer tper = CreateTimer()
    integer hper = GetHandleId(tper)
    effect ef
    integer lvl = GetUnitAbilityLevel(caster, 'A072')
    real damage = $F * lvl + 5 * lvl * lvl + 20.
    loop
        exitwhen lop > 18
        x = xloc + 350. * Cos(angle * bj_DEGTORAD)
        y = yloc + 350. * Sin(angle * bj_DEGTORAD)
        if IsTerrainPathable(x, y, PATHING_TYPE_FLYABILITY) == false then
            water[lop] = CreateUnit(p, 'h00U', x, y, .0)
            SaveUnitHandle(udg_hash, hper, 5 + lop, water[lop])
            ef = AddSpecialEffectTarget("war3mapImported\\s_WateryAura.mdx", water[lop], "chest")
            SaveEffectHandle(udg_hash, GetHandleId(water[lop]), 1, ef)
            ef = null
        endif
        angle = angle + 20.
        lop = lop + 1
        water[lop] = null
    endloop
    SaveUnitHandle(udg_hash, hper, 1, caster)
    SaveReal(udg_hash, hper, 2, xloc)
    SaveReal(udg_hash, hper, 3, yloc)
    SaveInteger(udg_hash, hper, 4, wait)
    SaveReal(udg_hash, hper, 5, damage)
    TimerStart(tper, .04, true, function Trig_Opening_Streams_periodic_Actions)
    RemoveLocation(loc)
endfunction

function Trig_Opening_Streams_Conditions returns boolean
    return GetSpellAbilityId() == 'A072'
endfunction

function InitTrig_Opening_Streams
    integer index = 0
    gg_trg_Opening_Streams = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Opening_Streams, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Opening_Streams, Condition(function Trig_Opening_Streams_Conditions))
    TriggerAddAction(gg_trg_Opening_Streams, function Trig_Opening_Streams_Actions)
endfunction
