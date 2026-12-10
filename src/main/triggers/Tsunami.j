trigger gg_trg_Tsunami = null

function Trig_Tsunami_periodic_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    integer wait = LoadInteger(udg_hash, h, 2)
    real damage = LoadReal(udg_hash, h, 3)
    group g = LoadGroupHandle(udg_hash, h, 4)
    unit array water
    integer lop = 1
    group grup = CreateGroup()
    unit Picked
    real x
    real y
    boolean create
    integer count
    integer lopa
    unit dammi
    if wait > 0 then
        loop
            exitwhen lop > 60
            water[lop] = LoadUnitHandle(udg_hash, h, 5 + lop)
            x = GetUnitX(water[lop]) + 25. * Cos(GetUnitFacing(water[lop]) * bj_DEGTORAD)
            y = GetUnitY(water[lop]) + 25. * Sin(GetUnitFacing(water[lop]) * bj_DEGTORAD)
            if IsTerrainPathable(x, y, PATHING_TYPE_FLYABILITY) == false then
                SetUnitPosition(water[lop], x, y)
            endif
            GroupEnumUnitsInRange(grup, x, y, '}', null)
            loop
                Picked = FirstOfGroup(grup)
                exitwhen Picked == null
                if IsUnitEnemy(Picked, GetOwningPlayer(caster)) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitInGroup(Picked, g) == false then
                    UnitDamageTarget(caster, Picked, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
                    AddSpecialEffectTarget("Abilities\\Spells\\Other\\CrushingWave\\CrushingWaveDamage.mdl", Picked, "chest")
                    GroupAddUnit(g, Picked)
                endif
                GroupRemoveUnit(grup, Picked)
            endloop
            Picked = null
            water[lop] = null
            lop = lop + 1
        endloop
        wait = wait - 1
        SaveInteger(udg_hash, h, 2, wait)
        SaveGroupHandle(udg_hash, h, 4, g)
    else
        create = LoadBoolean(udg_hash, h, 5)
        if create then
            count = GetUnitAbilityLevel(caster, 'A06Z') + 2 - LoadInteger(udg_hash, GetHandleId(caster), 64)
            SaveInteger(udg_hash, GetHandleId(caster), 64, GetUnitAbilityLevel(caster, 'A06Z') + 2)
            lopa = 1
            loop
                exitwhen lopa > count
                water[lop] = LoadUnitHandle(udg_hash, h, 5 + GetRandomInt(1, 60))
                dammi = CreateUnit(GetOwningPlayer(caster), udg_spirits_of_water[GetUnitAbilityLevel(caster, 'A06Z')], GetUnitX(water[lop]), GetUnitY(water[lop]), GetRandomReal(0, 360))
                SaveUnitHandle(udg_hash, GetHandleId(dammi), 63, caster)
                dammi = null
                water[lop] = null
                lopa = lopa + 1
            endloop
        endif
        loop
            exitwhen lop > 60
            water[lop] = LoadUnitHandle(udg_hash, h, 5 + lop)
            x = GetUnitX(water[lop])
            y = GetUnitY(water[lop])
            if lop - lop / 2 * 2 == 0 then
                AddSpecialEffect("Objects\\Spawnmodels\\Naga\\NagaDeath\\NagaDeath.mdl", x, y)
            endif
            if lop - lop / 4 * 4 == 0 then
                AddSpecialEffect("war3mapImported\\AquaSpike.mdx", x, y)
            endif
            DestroyEffect(LoadEffectHandle(udg_hash, GetHandleId(water[lop]), 1))
            KillUnit(water[lop])
            water[lop] = null
            FlushChildHashtable(udg_hash, GetHandleId(water[lop]))
            lop = lop + 1
        endloop
        GroupClear(g)
        DestroyGroup(g)
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    endif
    DestroyGroup(grup)
endfunction

function Trig_Tsunami_Actions
    unit caster = GetSpellAbilityUnit()
    player p = GetOwningPlayer(caster)
    location loc = GetSpellTargetLoc()
    real xloc = GetLocationX(loc)
    real yloc = GetLocationY(loc)
    real xc = GetUnitX(caster)
    real yc = GetUnitY(caster)
    unit array water
    integer lopa = 1
    integer lopb = 1
    real anglecaster = bj_RADTODEG * Atan2(yloc - GetUnitY(caster), xloc - GetUnitX(caster))
    real xsmec = xc - 400. * Cos(anglecaster * bj_DEGTORAD)
    real ysmec = yc - 400. * Sin(anglecaster * bj_DEGTORAD)
    real xp = xsmec + 630. * Cos((anglecaster - 90.) * bj_DEGTORAD)
    real yp = ysmec + 630. * Sin((anglecaster - 90.) * bj_DEGTORAD)
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    integer wait = 40
    integer lvl = GetUnitAbilityLevel(caster, 'A078')
    integer lvlup = GetUnitAbilityLevel(caster, 'A0Q9')
    boolean create
    real damage
    group g = CreateGroup()
    effect ef
    if lvl > 0 then
        damage = lvl * (2. * (62.5 + GetHeroInt(caster, true)))
        create = false
    endif
    if lvlup > 0 then
        damage = lvlup * (2. * (87.5 + GetHeroInt(caster, true))) + 25.
        create = true
    endif
    loop
        exitwhen lopa > 3
        xp = xp + 80. * Cos(anglecaster * bj_DEGTORAD)
        yp = yp + 80. * Sin(anglecaster * bj_DEGTORAD)
        lopb = 1
        loop
            exitwhen lopb > 20
            if IsTerrainPathable(xp - lopb * 60. * Cos((anglecaster - 90.) * bj_DEGTORAD), yp - lopb * 60. * Sin((anglecaster - 90.) * bj_DEGTORAD), PATHING_TYPE_FLYABILITY) == false then
                water[20 * lopa + lopb - 20] = CreateUnit(p, 'h00U', xp - lopb * 60. * Cos((anglecaster - 90.) * bj_DEGTORAD), yp - lopb * 60. * Sin((anglecaster - 90.) * bj_DEGTORAD), anglecaster)
                ef = AddSpecialEffectTarget("war3mapImported\\s_WateryAura.mdx", water[20 * lopa + lopb - 20], "chest")
                SaveUnitHandle(udg_hash, h, 5 + 20 * lopa + lopb - 20, water[20 * lopa + lopb - 20])
                SaveEffectHandle(udg_hash, GetHandleId(water[20 * lopa + lopb - 20]), 1, ef)
                ef = null
                water[20 * lopa + lopb - 20] = null
            endif
            lopb = lopb + 1
        endloop
        lopa = lopa + 1
    endloop
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveInteger(udg_hash, h, 2, wait)
    SaveReal(udg_hash, h, 3, damage)
    SaveBoolean(udg_hash, h, 5, create)
    SaveGroupHandle(udg_hash, h, 4, g)
    TimerStart(t, .04, true, function Trig_Tsunami_periodic_Actions)
    RemoveLocation(loc)
endfunction

function Trig_Tsunami_Conditions returns boolean
    return GetSpellAbilityId() == 'A078' or GetSpellAbilityId() == 'A0Q9'
endfunction

function InitTrig_Tsunami
    integer index = 0
    gg_trg_Tsunami = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Tsunami, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Tsunami, Condition(function Trig_Tsunami_Conditions))
    TriggerAddAction(gg_trg_Tsunami, function Trig_Tsunami_Actions)
endfunction
