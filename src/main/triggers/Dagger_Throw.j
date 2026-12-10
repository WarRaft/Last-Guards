trigger gg_trg_Dagger_Throw = null

function Trig_Dagger_Throw_Dest_Actions
    KillDestructable(GetEnumDestructable())
endfunction

function Trig_Dagger_Throw_Move_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    group gdamage = LoadGroupHandle(udg_hash, h, 2)
    real damage = LoadReal(udg_hash, h, 3)
    integer adddamage = LoadInteger(udg_hash, h, 4)
    integer wait = LoadInteger(udg_hash, h, 5)
    real angle = LoadReal(udg_hash, h, 6)
    unit dagger = LoadUnitHandle(udg_hash, h, 7)
    boolean tuda = LoadBoolean(udg_hash, h, 8)
    integer alldamage = LoadInteger(udg_hash, h, 9)
    real x = GetUnitX(dagger)
    real y = GetUnitY(dagger)
    player p = GetOwningPlayer(caster)
    group g = CreateGroup()
    unit Picked
    real dist
    boolean dest = false
    rect r = Rect(x - 100., y - 100., x + 100., y + 100.)
    timer t2
    integer h2
    EnumDestructablesInRect(r, null, function Trig_Dagger_Throw_Dest_Actions)
    if wait > 0 and tuda then
        wait = wait - 1
        SaveInteger(udg_hash, h, 5, wait)
        SetUnitPosition(dagger, x + 24. * Cos(angle * bj_DEGTORAD), y + 24. * Sin(angle * bj_DEGTORAD))
    endif
    if wait == 0 then
        tuda = false
        SaveBoolean(udg_hash, h, 8, tuda)
    endif
    if tuda == false then
        angle = bj_RADTODEG * Atan2(GetUnitY(caster) - y, GetUnitX(caster) - x)
        dist = SquareRoot((GetUnitX(caster) - x) * (GetUnitX(caster) - x) + (GetUnitY(caster) - y) * (GetUnitY(caster) - y))
        SetUnitPosition(dagger, x + 24. * Cos(angle * bj_DEGTORAD), y + 24. * Sin(angle * bj_DEGTORAD))
        if dist < 50. then
            dest = true
        endif
    endif
    GroupEnumUnitsInRange(g, x, y, 125., null)
    loop
        Picked = FirstOfGroup(g)
        exitwhen Picked == null
        if IsUnitEnemy(Picked, p) and IsUnitInGroup(Picked, gdamage) == false and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
            GroupAddUnit(gdamage, Picked)
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\SentinelMissile\\SentinelMissile.mdl", Picked, "chest"))
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\SentinelMissile\\SentinelMissile.mdl", Picked, "origin"))
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\SentinelMissile\\SentinelMissile.mdl", Picked, "head"))
            DestroyEffect(AddSpecialEffectTarget("Objects\\Spawnmodels\\Human\\HumanBlood\\HumanBloodPeasant.mdl", Picked, "origin"))
            DestroyEffect(AddSpecialEffectTarget("Objects\\Spawnmodels\\Critters\\Albatross\\CritterBloodAlbatross.mdl", Picked, "origin"))
            DestroyEffect(AddSpecialEffectTarget("Objects\\Spawnmodels\\Human\\HumanBlood\\BloodElfSpellThiefBlood.mdl", Picked, "chest"))
            alldamage = alldamage + adddamage
            UnitDamageTarget(caster, Picked, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
        endif
        GroupRemoveUnit(g, Picked)
    endloop
    SaveInteger(udg_hash, h, 9, alldamage)
    SaveGroupHandle(udg_hash, h, 2, gdamage)
    if dest then
        GroupClear(gdamage)
        DestroyGroup(gdamage)
        RemoveUnit(dagger)
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
        if alldamage > 0 then
            SetAttackAbilityLevel(caster, alldamage)
            t2 = CreateTimer()
            h2 = GetHandleId(t2)
            SaveUnitHandle(udg_hash, h2, 1, caster)
            SaveInteger(udg_hash, h2, 2, alldamage)
            SaveEffectHandle(udg_hash, h2, 3, AddSpecialEffectTarget("Effects\\Prismatic Missile Fixed.mdx", caster, "weapon"))
            TimerStart(t2, 6., false, function Trig_Dash_Remove_Damge_Actions)
        endif
    endif
    GroupClear(g)
    DestroyGroup(g)
    RemoveRect(r)
endfunction

function Trig_Dagger_Throw_Actions
    unit caster = GetSpellAbilityUnit()
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    unit target = GetSpellTargetUnit()
    real angle
    group gdamage = CreateGroup()
    integer lvl = GetUnitAbilityLevel(caster, 'A0P2')
    real damage = 40. * lvl
    integer adddamage = 2 + lvl
    integer alldamage = 0
    location loc
    real tx
    real ty
    real dist
    unit dagger
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    if target == null then
        loc = GetSpellTargetLoc()
        tx = GetLocationX(loc)
        ty = GetLocationY(loc)
    else
        tx = GetUnitX(target)
        ty = GetUnitY(target)
    endif
    angle = bj_RADTODEG * Atan2(ty - y, tx - x)
    dist = SquareRoot((tx - x) * (tx - x) + (ty - y) * (ty - y))
    if target == caster then
        angle = GetUnitFacing(caster)
        dist = 900.
    endif
    dagger = CreateUnit(GetOwningPlayer(caster), 'h00N', x, y, angle)
    SetUnitX(dagger, x + 20. * Cos(angle * bj_DEGTORAD))
    SetUnitY(dagger, y + 20. * Sin(angle * bj_DEGTORAD))
    SetUnitTimeScale(dagger, 4.)
    SetUnitScale(dagger, 1.5, 1.5, 1.5)
    SetUnitPathing(dagger, false)
    SetUnitFlyHeight(dagger, 50., .0)
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveGroupHandle(udg_hash, h, 2, gdamage)
    SaveReal(udg_hash, h, 3, damage)
    SaveInteger(udg_hash, h, 4, adddamage)
    SaveInteger(udg_hash, h, 5, R2I(dist / 24))
    SaveReal(udg_hash, h, 6, angle)
    SaveUnitHandle(udg_hash, h, 7, dagger)
    SaveBoolean(udg_hash, h, 8, true)
    SaveInteger(udg_hash, h, 9, alldamage)
    TimerStart(t, .03, true, function Trig_Dagger_Throw_Move_Actions)
    RemoveLocation(loc)
endfunction

function Trig_Dagger_Throw_Conditions returns boolean
    return GetSpellAbilityId() == 'A0P2'
endfunction

function InitTrig_Dagger_Throw
    integer index = 0
    gg_trg_Dagger_Throw = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Dagger_Throw, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Dagger_Throw, Condition(function Trig_Dagger_Throw_Conditions))
    TriggerAddAction(gg_trg_Dagger_Throw, function Trig_Dagger_Throw_Actions)
endfunction
