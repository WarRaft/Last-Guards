trigger gg_trg_Night_Heart = null

function Trig_Night_Heart_Periodic_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    effect ef = LoadEffectHandle(udg_hash, h, 2)
    integer bonus = LoadInteger(udg_hash, h, 3)
    SetHeroAgi(caster, GetHeroAgi(caster, false) - bonus, true)
    SaveBoolean(udg_hash, GetHandleId(caster), $7F, false)
    FlushChildHashtable(udg_hash, h)
    DestroyTimer(t)
    DestroyEffect(ef)
endfunction

function Trig_Night_Heart_Actions
    unit caster = GetSpellAbilityUnit()
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    effect ef = AddSpecialEffectTarget("Effects\\StarfallCaster.mdl", caster, "origin")
    integer bonus = $F + $F * GetUnitAbilityLevel(caster, 'A0NV')
    unit dammi = CreateUnit(GetOwningPlayer(caster), 'h00H', .0, .0, .0)
    item it = CreateItem('I010', .0, .0)
    UnitApplyTimedLife(dammi, 'BTLF', 10.)
    UnitAddItem(dammi, it)
    UnitUseItem(dammi, GetItemOfTypeFromUnitBJ(dammi, 'I010'))
    PlaySoundBJ(gg_snd_HuntressYesAttack4)
    SetHeroAgi(caster, GetHeroAgi(caster, false) + bonus, true)
    SaveBoolean(udg_hash, GetHandleId(caster), $7F, true)
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveEffectHandle(udg_hash, h, 2, ef)
    SaveInteger(udg_hash, h, 3, bonus)
    TimerStart(t, 20., false, function Trig_Night_Heart_Periodic_Actions)
endfunction

function Trig_Night_Heart_Conditions returns boolean
    return GetSpellAbilityId() == 'A0NV'
endfunction

function InitTrig_Night_Heart
    integer index = 0
    gg_trg_Night_Heart = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Night_Heart, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Night_Heart, Condition(function Trig_Night_Heart_Conditions))
    TriggerAddAction(gg_trg_Night_Heart, function Trig_Night_Heart_Actions)
endfunction
