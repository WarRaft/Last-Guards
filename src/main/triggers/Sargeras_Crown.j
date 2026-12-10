trigger gg_trg_Sargeras_Crown = null

function Trig_Sargeras_Crown_Remove_Bonuses_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit target = LoadUnitHandle(udg_hash, h, 1)
    integer bonusstr = LoadInteger(udg_hash, h, 2)
    integer bonusagi = LoadInteger(udg_hash, h, 3)
    integer bonusint = LoadInteger(udg_hash, h, 4)
    effect ef = LoadEffectHandle(udg_hash, h, 5)
    SetHeroStr(target, GetHeroStr(target, false) - bonusstr, true)
    SetHeroAgi(target, GetHeroAgi(target, false) - bonusagi, true)
    SetHeroInt(target, GetHeroInt(target, false) - bonusint, true)
    SaveBoolean(udg_hash, GetHandleId(target), '}', false)
    FlushChildHashtable(udg_hash, h)
    DestroyTimer(t)
    DestroyEffect(ef)
endfunction

function Trig_Sargeras_Crown_Actions
    unit caster = GetSpellAbilityUnit()
    unit target = GetSpellTargetUnit()
    integer id = GetSpellAbilityId()
    real bonus = .0
    real time = .0
    effect ef
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    integer bonusstr
    integer bonusagi
    integer bonusint
    if id == 'A0N2' then
        bonus = .3
        time = 7.
    endif
    if id == 'A0N3' then
        bonus = .5
        time = 9.
    endif
    if id == 'A0N4' then
        bonus = .7
        time = 11.
    endif
    if LoadBoolean(udg_hash, GetHandleId(target), '}') == false then
        ef = AddSpecialEffectTarget("Effects\\HolyBlessing.mdl", target, "origin")
        SaveBoolean(udg_hash, GetHandleId(target), '}', true)
        bonusstr = R2I(GetHeroStr(target, true) * bonus)
        bonusagi = R2I(GetHeroAgi(target, true) * bonus)
        bonusint = R2I(GetHeroInt(target, true) * bonus)
        SetHeroStr(target, GetHeroStr(target, false) + bonusstr, true)
        SetHeroAgi(target, GetHeroAgi(target, false) + bonusagi, true)
        SetHeroInt(target, GetHeroInt(target, false) + bonusint, true)
        SaveUnitHandle(udg_hash, h, 1, target)
        SaveInteger(udg_hash, h, 2, bonusstr)
        SaveInteger(udg_hash, h, 3, bonusagi)
        SaveInteger(udg_hash, h, 4, bonusint)
        SaveEffectHandle(udg_hash, h, 5, ef)
        TimerStart(t, time, false, function Trig_Sargeras_Crown_Remove_Bonuses_Actions)
    else
        SimError(GetOwningPlayer(caster), "На этого героя уже наложено Благославление Саргераса.")
    endif
endfunction

function Trig_Sargeras_Crown_Conditions returns boolean
    return GetSpellAbilityId() == 'A0N2' or GetSpellAbilityId() == 'A0N3' or GetSpellAbilityId() == 'A0N4'
endfunction

function InitTrig_Sargeras_Crown
    integer index = 0
    gg_trg_Sargeras_Crown = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Sargeras_Crown, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Sargeras_Crown, Condition(function Trig_Sargeras_Crown_Conditions))
    TriggerAddAction(gg_trg_Sargeras_Crown, function Trig_Sargeras_Crown_Actions)
endfunction
