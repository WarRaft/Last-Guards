trigger gg_trg_Throw_Meat = null

function Trig_Throw_Meat_Move2_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit u = LoadUnitHandle(udg_hash, h, 1)
    PauseUnit(u, false)
    if GetUnitState(u, UNIT_STATE_LIFE) >= .405 then
        SetUnitAnimation(u, "stand")
        IssuePointOrderById(u, $D000F, GetRectCenterX(gg_rct_cast_magi), GetRectCenterY(gg_rct_cast_magi))
    endif
    FlushChildHashtable(udg_hash, h)
    DestroyTimer(t)
endfunction

function Trig_Throw_Meat_Move_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster
    unit target = LoadUnitHandle(udg_hash, h, 4)
    real damage
    real stuntime
    real angle
    unit dagger = LoadUnitHandle(udg_hash, h, 7)
    real x = GetUnitX(dagger)
    real y = GetUnitY(dagger)
    real xt = GetUnitX(target)
    real yt = GetUnitY(target)
    real dist
    unit zombie
    integer h2
    timer t2
    angle = bj_RADTODEG * Atan2(yt - y, xt - x)
    dist = SquareRoot((xt - x) * (xt - x) + (yt - y) * (yt - y))
    SetUnitPosition(dagger, x + 21. * Cos(angle * bj_DEGTORAD), y + 21. * Sin(angle * bj_DEGTORAD))
    if dist < 50. or GetUnitState(target, UNIT_STATE_LIFE) < .405 then
        caster = LoadUnitHandle(udg_hash, h, 1)
        damage = LoadReal(udg_hash, h, 2)
        stuntime = LoadReal(udg_hash, h, 3)
        DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\MeatwagonMissile\\MeatwagonMissile.mdl", target, "chest"))
        UnitDamageTarget(caster, target, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
        StunUnitTimed(target, stuntime)
        DestroyEffect(LoadEffectHandle(udg_hash, h, 8))
        zombie = CreateUnit(GetOwningPlayer(caster), 'n00H', xt + GetRandomReal(30., 100.), yt + GetRandomReal(30., 100.), GetRandomReal(.0, 360.))
        t2 = CreateTimer()
        h2 = GetHandleId(t2)
        PauseUnit(zombie, true)
        SetUnitAnimation(zombie, "Birth")
        SaveUnitHandle(udg_hash, h2, 1, zombie)
        TimerStart(t2, 2.33, false, function Trig_Throw_Meat_Move2_Actions)
        RemoveUnit(dagger)
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    endif
endfunction

function Trig_Throw_Meat_Actions
    unit caster = GetSpellAbilityUnit()
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    unit target = GetSpellTargetUnit()
    real tx = GetUnitX(target)
    real ty = GetUnitY(target)
    real damage = 100.
    real stuntime = 2.
    real angle
    real dist
    unit dagger
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    effect ef
    angle = bj_RADTODEG * Atan2(ty - y, tx - x)
    dist = SquareRoot((tx - x) * (tx - x) + (ty - y) * (ty - y))
    dagger = CreateUnit(GetOwningPlayer(caster), 'h00U', x, y, angle)
    SetUnitX(dagger, x + 150. * Cos((angle + 90.) * bj_DEGTORAD))
    SetUnitY(dagger, y + 150. * Sin((angle + 90.) * bj_DEGTORAD))
    UnitAddAbility(dagger, 'Amrf')
    UnitRemoveAbility(dagger, 'Amrf')
    SetUnitScale(dagger, 1.5, 1.5, 1.5)
    SetUnitPathing(dagger, false)
    SetUnitFlyHeight(dagger, 200., .0)
    SetUnitFlyHeight(dagger, 25., $AF * 700 / dist)
    ef = AddSpecialEffectTarget("Abilities\\Weapons\\MeatwagonMissile\\MeatwagonMissile.mdl", dagger, "origin")
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveReal(udg_hash, h, 2, damage)
    SaveReal(udg_hash, h, 3, stuntime)
    SaveUnitHandle(udg_hash, h, 4, target)
    SaveUnitHandle(udg_hash, h, 7, dagger)
    SaveEffectHandle(udg_hash, h, 8, ef)
    TimerStart(t, .03, true, function Trig_Throw_Meat_Move_Actions)
endfunction

function Trig_Throw_Meat_Conditions returns boolean
    return GetSpellAbilityId() == 'A0PI'
endfunction

function InitTrig_Throw_Meat
    integer index = 0
    gg_trg_Throw_Meat = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Throw_Meat, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Throw_Meat, Condition(function Trig_Throw_Meat_Conditions))
    TriggerAddAction(gg_trg_Throw_Meat, function Trig_Throw_Meat_Actions)
endfunction
