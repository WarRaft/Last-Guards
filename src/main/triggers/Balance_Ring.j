trigger gg_trg_Balance_Ring = null

function Trig_Balance_Ring_Actions
    unit caster = GetSpellAbilityUnit()
    real hp = GetUnitState(caster, UNIT_STATE_LIFE)
    real hp2
    real removehp = 200.
    if GetUnitState(caster, UNIT_STATE_MANA) < GetUnitState(caster, UNIT_STATE_MAX_MANA) * .5 then
        if hp > removehp then
            hp2 = removehp
        else
            hp2 = hp - 1.
        endif
        SetUnitState(caster, UNIT_STATE_LIFE, hp - hp2)
        SetUnitState(caster, UNIT_STATE_MANA, GetUnitState(caster, UNIT_STATE_MANA) + 250.)
    else
        if hp > removehp then
            hp2 = removehp
        else
            hp2 = hp - 1.
        endif
        SetUnitState(caster, UNIT_STATE_LIFE, hp - hp2)
        SetUnitState(caster, UNIT_STATE_MANA, GetUnitState(caster, UNIT_STATE_MANA) + 150.)
    endif
    DestroyEffect(AddSpecialEffectTarget("Effects\\RefreshingSurge.mdl", caster, "origin"))
endfunction

function Trig_Balance_Ring_Conditions returns boolean
    return GetSpellAbilityId() == 'A0NQ'
endfunction

function InitTrig_Balance_Ring
    integer index = 0
    gg_trg_Balance_Ring = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Balance_Ring, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Balance_Ring, Condition(function Trig_Balance_Ring_Conditions))
    TriggerAddAction(gg_trg_Balance_Ring, function Trig_Balance_Ring_Actions)
endfunction
