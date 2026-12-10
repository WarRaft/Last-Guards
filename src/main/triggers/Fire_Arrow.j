trigger gg_trg_Fire_Arrow = null

function Trig_Fire_Arrow_Move_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    unit target = LoadUnitHandle(udg_hash, h, 5)
    unit orb = LoadUnitHandle(udg_hash, h, 3)
    effect ef
    real x = GetUnitX(orb)
    real y = GetUnitY(orb)
    real xt = GetUnitX(target)
    real yt = GetUnitY(target)
    real xorb
    real yorb
    real angle = bj_RADTODEG * Atan2(yt - y, xt - x)
    real dist = SquareRoot((xt - x) * (xt - x) + (yt - y) * (yt - y))
    player p
    real damage
    unit dammi
    boolean destroy = false
    xorb = x + 24. * Cos(angle * bj_DEGTORAD)
    yorb = y + 24. * Sin(angle * bj_DEGTORAD)
    SetUnitPosition(orb, xorb, yorb)
    dist = SquareRoot((xt - xorb) * (xt - xorb) + (yt - yorb) * (yt - yorb))
    SetUnitFacing(orb, angle)
    if GetUnitState(target, UNIT_STATE_LIFE) < .405 then
        destroy = true
    endif
    if dist < 20. and GetUnitState(target, UNIT_STATE_LIFE) > .405 then
        SetUnitPosition(orb, xt, yt)
        p = GetOwningPlayer(caster)
        damage = LoadReal(udg_hash, h, 2)
        if GetUnitState(target, UNIT_STATE_LIFE) > .0 and IsUnitType(target, UNIT_TYPE_STRUCTURE) == false and IsUnitType(target, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(target) != 'h00U' then
            UnitDamageTarget(caster, target, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\RedDragonBreath\\RedDragonMissile.mdl", target, "chest"))
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Items\\AIfb\\AIfbSpecialArt.mdl", target, "chest"))
            dammi = CreateUnit(p, 'h00U', xt, yt, .0)
            UnitApplyTimedLife(dammi, 'BTLF', 1.)
            UnitAddAbility(dammi, 'A0NG')
            IssueTargetOrderById(dammi, $D02B6, target)
        endif
        destroy = true
    endif
    if destroy then
        KillUnit(orb)
        ef = LoadEffectHandle(udg_hash, h, 4)
        DestroyEffect(ef)
        DestroyTimer(t)
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    endif
endfunction

function Trig_Fire_Arrow_Actions
    unit caster = GetSpellAbilityUnit()
    player p = GetOwningPlayer(caster)
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    unit target = GetSpellTargetUnit()
    real xt = GetUnitX(target)
    real yt = GetUnitY(target)
    real angle = bj_RADTODEG * Atan2(yt - y, xt - x)
    real damage = 25.
    unit orb = CreateUnit(p, 'h00U', x, y, angle)
    effect ef = AddSpecialEffectTarget("Abilities\\Weapons\\SearingArrow\\SearingArrowMissile.mdl", orb, "origin")
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    SetUnitX(orb, x + 30. * Cos(angle * bj_DEGTORAD))
    SetUnitY(orb, y + 30. * Sin(angle * bj_DEGTORAD))
    SetUnitFlyHeight(orb, 60., .0)
    SetUnitScale(orb, 1.2, 1.2, 1.2)
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveReal(udg_hash, h, 2, damage)
    SaveUnitHandle(udg_hash, h, 3, orb)
    SaveEffectHandle(udg_hash, h, 4, ef)
    SaveUnitHandle(udg_hash, h, 5, target)
    TimerStart(t, .03, true, function Trig_Fire_Arrow_Move_Actions)
endfunction

function Trig_Fire_Arrow_Conditions returns boolean
    return GetSpellAbilityId() == 'A0NF'
endfunction

function InitTrig_Fire_Arrow
    integer index = 0
    gg_trg_Fire_Arrow = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Fire_Arrow, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Fire_Arrow, Condition(function Trig_Fire_Arrow_Conditions))
    TriggerAddAction(gg_trg_Fire_Arrow, function Trig_Fire_Arrow_Actions)
endfunction
