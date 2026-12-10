trigger gg_trg_Water_Explosion = null

function Trig_water_explosion_Dest_Actions
    KillDestructable(GetEnumDestructable())
endfunction

function Trig_water_explosion_periodic_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    integer amount = LoadInteger(udg_hash, h, 1)
    unit caster = LoadUnitHandle(udg_hash, h, 2)
    real xloc = LoadReal(udg_hash, h, 3)
    real yloc = LoadReal(udg_hash, h, 4)
    real damage = LoadReal(udg_hash, h, 5)
    real stuntime = LoadReal(udg_hash, h, 6)
    real angle = 0
    real angle2 = 0
    real dist = 0
    real x = 0
    real y = 0
    group g
    group gmain = CreateGroup()
    player p = GetOwningPlayer(caster)
    unit Picked
    rect r
    if amount == 7 then
        angle = 51.43
        angle2 = 51.43
        dist = $AF
    endif
    if amount == 1 then
        angle = 120.
        angle2 = 120.
        dist = 0
    endif
    if amount == $D then
        angle = 27.69
        angle2 = 27.69
        dist = 350
    endif
    bj_forLoopAIndex = 1
    loop
        exitwhen bj_forLoopAIndex > amount
        g = CreateGroup()
        x = xloc + dist * Cos(angle * bj_DEGTORAD)
        y = yloc + dist * Sin(angle * bj_DEGTORAD)
        r = Rect(x - 100., y - 100., x + 100., y + 100.)
        EnumDestructablesInRect(r, null, function Trig_water_explosion_Dest_Actions)
        RemoveRect(r)
        r = null
        DestroyEffect(AddSpecialEffect("war3mapImported\\s_WateryAura.mdx", x, y))
        DestroyEffect(AddSpecialEffect("Objects\\Spawnmodels\\Naga\\NagaDeath\\NagaDeath.mdl", x, y))
        GroupEnumUnitsInRange(g, x, y, 100., null)
        GroupAddGroup(g, gmain)
        GroupClear(g)
        DestroyGroup(g)
        g = null
        bj_forLoopAIndex = bj_forLoopAIndex + 1
        angle = angle + angle2
    endloop
    loop
        Picked = FirstOfGroup(gmain)
        exitwhen Picked == null
        if IsUnitEnemy(Picked, p) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
            UnitDamageTarget(caster, Picked, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
            StunUnitTimed(Picked, stuntime)
        endif
        GroupRemoveUnit(gmain, Picked)
    endloop
    SaveInteger(udg_hash, h, 1, amount - 6)
    if amount < -1 then
        DestroyTimer(t)
        FlushChildHashtable(udg_hash, h)
    else
        TimerStart(t, .75, false, function Trig_water_explosion_periodic_Actions)
    endif
    GroupClear(gmain)
    DestroyGroup(gmain)
endfunction

function Trig_water_explosion_Actions
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    integer amount = $D
    unit caster = GetSpellAbilityUnit()
    location loc = GetSpellTargetLoc()
    real xloc = GetLocationX(loc)
    real yloc = GetLocationY(loc)
    integer lvl = GetUnitAbilityLevel(caster, 'A071')
    real damage
    real stuntime = 1.35 + .15 * lvl
    if lvl == 1 then
        damage = 30.
    endif
    if lvl == 2 then
        damage = 55.
    endif
    if lvl == 3 then
        damage = 75.
    endif
    if lvl == 4 then
        damage = 110.
    endif
    if lvl == 5 then
        damage = 145.
    endif
    if lvl == 6 then
        damage = 190.
    endif
    SaveInteger(udg_hash, h, 1, amount)
    SaveUnitHandle(udg_hash, h, 2, caster)
    SaveReal(udg_hash, h, 3, xloc)
    SaveReal(udg_hash, h, 4, yloc)
    SaveReal(udg_hash, h, 5, damage)
    SaveReal(udg_hash, h, 6, stuntime)
    TimerStart(t, .06, false, function Trig_water_explosion_periodic_Actions)
    RemoveLocation(loc)
endfunction

function Trig_water_explosion_Conditions returns boolean
    return GetSpellAbilityId() == 'A071'
endfunction

function InitTrig_Water_Explosion
    integer index = 0
    gg_trg_Water_Explosion = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Water_Explosion, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Water_Explosion, Condition(function Trig_water_explosion_Conditions))
    TriggerAddAction(gg_trg_Water_Explosion, function Trig_water_explosion_Actions)
endfunction
