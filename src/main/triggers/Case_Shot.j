trigger gg_trg_Case_Shot = null

function Trig_Case_Shot_Move_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    group gdamage
    real damage
    effect ef
    integer wait = LoadInteger(udg_hash, h, 5)
    real angle = LoadReal(udg_hash, h, 6)
    unit dagger = LoadUnitHandle(udg_hash, h, 7)
    integer lvl
    real x = GetUnitX(dagger) + 40. * Cos(angle * bj_DEGTORAD)
    real y = GetUnitY(dagger) + 40. * Sin(angle * bj_DEGTORAD)
    player p = GetOwningPlayer(caster)
    group g = CreateGroup()
    unit Picked
    boolean dest = false
    boolean explode = false
    unit dammi
    real angle2
    if wait > 0 then
        wait = wait - 1
        SaveInteger(udg_hash, h, 5, wait)
        SetUnitPosition(dagger, x, y)
        GroupEnumUnitsInRange(g, x, y, 125., null)
        loop
            Picked = FirstOfGroup(g)
            exitwhen Picked == null
            if IsUnitEnemy(Picked, p) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
                explode = true
            endif
            GroupRemoveUnit(g, Picked)
        endloop
        GroupClear(g)
        DestroyGroup(g)
    else
        dest = true
    endif
    if explode then
        dest = true
        gdamage = CreateGroup()
        lvl = LoadInteger(udg_hash, h, 9)
        damage = LoadReal(udg_hash, h, 3)
        GroupEnumUnitsInRange(gdamage, x, y, 300., null)
        loop
            Picked = FirstOfGroup(gdamage)
            exitwhen Picked == null
            if IsUnitEnemy(Picked, p) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\Rifle\\RifleImpact.mdl", Picked, "chest"))
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\GyroCopter\\GyroCopterImpact.mdl", Picked, "chest"))
                DestroyEffect(AddSpecialEffectTarget("Objects\\Spawnmodels\\Human\\HumanBlood\\HumanBloodPeasant.mdl", Picked, "origin"))
                dammi = CreateUnit(p, 'h00U', x, y, .0)
                UnitApplyTimedLife(dammi, 'BTLF', 1.)
                UnitAddAbility(dammi, 'A0QS')
                SetUnitAbilityLevel(dammi, 'A0QS', lvl)
                IssueTargetOrderById(dammi, $D006B, Picked)
                dammi = null
                angle2 = bj_RADTODEG * Atan2(GetUnitY(Picked) - y, GetUnitX(Picked) - x)
                MoveUnit(Picked, 1., 600., 600., angle2, .0, false)
                UnitDamageTarget(caster, Picked, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
            endif
            GroupRemoveUnit(gdamage, Picked)
        endloop
        GroupClear(gdamage)
        DestroyGroup(gdamage)
    endif
    if dest then
        ef = LoadEffectHandle(udg_hash, h, 4)
        DestroyEffect(ef)
        DestroyEffect(AddSpecialEffect("Abilities\\Weapons\\CannonTowerMissile\\CannonTowerMissile.mdl", x, y))
        KillUnit(dagger)
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    endif
endfunction

function Trig_Case_Shot_Actions
    unit caster = GetSpellAbilityUnit()
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    unit target = GetSpellTargetUnit()
    real angle
    group gdamage = CreateGroup()
    integer lvl = GetUnitAbilityLevel(caster, 'A0QR')
    real damage = 20. * lvl + 10.
    location loc
    real tx
    real ty
    unit dagger
    effect ef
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
    if target == caster then
        angle = GetUnitFacing(caster)
    endif
    dagger = CreateUnit(GetOwningPlayer(caster), 'h00U', x, y, angle)
    ef = AddSpecialEffectTarget("Abilities\\Weapons\\CannonTowerMissile\\CannonTowerMissile.mdl", dagger, "origin")
    SetUnitX(dagger, x + 20. * Cos(angle * bj_DEGTORAD))
    SetUnitY(dagger, y + 20. * Sin(angle * bj_DEGTORAD))
    SetUnitTimeScale(dagger, 2.)
    SetUnitScale(dagger, 1.5, 1.5, 1.5)
    SetUnitPathing(dagger, false)
    SetUnitFlyHeight(dagger, 50., .0)
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveGroupHandle(udg_hash, h, 2, gdamage)
    SaveReal(udg_hash, h, 3, damage)
    SaveEffectHandle(udg_hash, h, 4, ef)
    SaveInteger(udg_hash, h, 5, R2I(900. / 40))
    SaveReal(udg_hash, h, 6, angle)
    SaveUnitHandle(udg_hash, h, 7, dagger)
    SaveInteger(udg_hash, h, 9, lvl)
    TimerStart(t, .03, true, function Trig_Case_Shot_Move_Actions)
    RemoveLocation(loc)
endfunction

function Trig_Case_Shot_Conditions returns boolean
    return GetSpellAbilityId() == 'A0QR'
endfunction

function InitTrig_Case_Shot
    integer index = 0
    gg_trg_Case_Shot = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Case_Shot, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Case_Shot, Condition(function Trig_Case_Shot_Conditions))
    TriggerAddAction(gg_trg_Case_Shot, function Trig_Case_Shot_Actions)
endfunction
