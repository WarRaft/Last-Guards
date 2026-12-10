trigger gg_trg_Fast_Attack = null

function Trig_Fast_Attack_Move_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    unit target = LoadUnitHandle(udg_hash, h, 4)
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    real xt = GetUnitX(target)
    real yt = GetUnitY(target)
    real angle = bj_RADTODEG * Atan2(yt - y, xt - x)
    real dist = SquareRoot((xt - x) * (xt - x) + (yt - y) * (yt - y))
    integer wait = LoadInteger(udg_hash, h, 2)
    if dist > 100. and GetUnitState(target, UNIT_STATE_LIFE) > .405 and GetUnitState(caster, UNIT_STATE_LIFE) > .405 then
        SetUnitPosition(caster, x + 20. * Cos(angle * bj_DEGTORAD), y + 20. * Sin(angle * bj_DEGTORAD))
        wait = wait + 1
        SaveInteger(udg_hash, h, 2, wait)
        if wait == 1 then
            SetUnitAnimationByIndex(caster, 2)
        endif
    else
        if GetUnitState(caster, UNIT_STATE_LIFE) > .405 then
            if GetUnitState(target, UNIT_STATE_LIFE) > .405 then
                IssueTargetOrderById(caster, $D000F, target)
            endif
            SetUnitAnimation(caster, "stand")
        endif
        SetUnitPathing(caster, true)
        SetUnitTimeScale(caster, 1.)
        DestroyEffect(LoadEffectHandle(udg_hash, h, 8))
        DestroyEffect(LoadEffectHandle(udg_hash, h, 9))
        DestroyEffect(LoadEffectHandle(udg_hash, h, $A))
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    endif
endfunction

function Trig_Fast_Attack_Actions
    unit caster = GetSpellAbilityUnit()
    unit target = GetSpellTargetUnit()
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    effect ef
    SetUnitAnimation(caster, "stand")
    SetUnitPathing(caster, false)
    SetUnitAnimationByIndex(caster, 2)
    SetUnitTimeScale(caster, 2.)
    ef = AddSpecialEffectTarget("Abilities\\Spells\\Other\\Tornado\\Tornado_Target.mdl", caster, "origin")
    SaveEffectHandle(udg_hash, h, 8, ef)
    ef = AddSpecialEffectTarget("Abilities\\Spells\\Other\\Tornado\\Tornado_Target.mdl", caster, "chest")
    SaveEffectHandle(udg_hash, h, 9, ef)
    ef = AddSpecialEffectTarget("Abilities\\Spells\\Other\\Tornado\\Tornado_Target.mdl", caster, "head")
    SaveEffectHandle(udg_hash, h, $A, ef)
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveUnitHandle(udg_hash, h, 4, target)
    SaveInteger(udg_hash, h, 2, 0)
    TimerStart(t, .03, true, function Trig_Fast_Attack_Move_Actions)
endfunction

function Trig_Fast_Attack_Conditions returns boolean
    return GetSpellAbilityId() == 'A0FC'
endfunction

function InitTrig_Fast_Attack
    integer index = 0
    gg_trg_Fast_Attack = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Fast_Attack, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Fast_Attack, Condition(function Trig_Fast_Attack_Conditions))
    TriggerAddAction(gg_trg_Fast_Attack, function Trig_Fast_Attack_Actions)
endfunction
