trigger gg_trg_TimeTalisman = null

function Trig_TimeTalisman_Remove_Bonuses_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit target = LoadUnitHandle(udg_hash, h, 1)
    integer as = LoadInteger(udg_hash, h, 2)
    effect ef = LoadEffectHandle(udg_hash, h, 5)
    SetAttackSpeedAbilityLevel(target, -as)
    SaveBoolean(udg_hash, GetHandleId(target), $B1, false)
    FlushChildHashtable(udg_hash, h)
    DestroyTimer(t)
    DestroyEffect(ef)
endfunction

function Trig_TimeTalisman_Actions
    unit caster = GetSpellAbilityUnit()
    unit target = GetSpellTargetUnit()
    integer id = GetSpellAbilityId()
    effect ef
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    integer as
    unit dammi
    dammi = CreateUnit(GetOwningPlayer(caster), 'h00U', GetUnitX(caster), GetUnitY(caster), .0)
    UnitApplyTimedLife(dammi, 'BTLF', 1.)
    UnitAddAbility(dammi, 'A0QQ')
    IssueTargetOrderById(dammi, $D0085, target)
    if id == 'A0QI' then
        as = 30
    endif
    if id == 'A0QM' then
        as = 45
    endif
    if id == 'A0QN' then
        as = 60
    endif
    if id == 'A0QO' then
        as = 75
    endif
    if id == 'A0QP' then
        as = 90
    endif
    if LoadBoolean(udg_hash, GetHandleId(target), $B1) == false then
        ef = AddSpecialEffectTarget("Punishment_Missle.mdx", target, "chest")
        SaveBoolean(udg_hash, GetHandleId(target), $B1, true)
        SetAttackSpeedAbilityLevel(target, as)
        SaveUnitHandle(udg_hash, h, 1, target)
        SaveInteger(udg_hash, h, 2, as)
        SaveEffectHandle(udg_hash, h, 5, ef)
        TimerStart(t, 10., false, function Trig_TimeTalisman_Remove_Bonuses_Actions)
    else
        SimError(GetOwningPlayer(caster), "На этого воина уже наложено заклинание: 'Обгоняя Время'.")
    endif
endfunction

function Trig_TimeTalisman_Conditions returns boolean
    return GetSpellAbilityId() == 'A0QI' or GetSpellAbilityId() == 'A0QM' or GetSpellAbilityId() == 'A0QN' or GetSpellAbilityId() == 'A0QO' or GetSpellAbilityId() == 'A0QP'
endfunction

function InitTrig_TimeTalisman
    integer index = 0
    gg_trg_TimeTalisman = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_TimeTalisman, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_TimeTalisman, Condition(function Trig_TimeTalisman_Conditions))
    TriggerAddAction(gg_trg_TimeTalisman, function Trig_TimeTalisman_Actions)
endfunction
