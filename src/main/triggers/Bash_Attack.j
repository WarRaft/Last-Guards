trigger gg_trg_Bash_Attack = null

function Trig_Bash_Attack_Actions
    unit caster = GetSpellAbilityUnit()
    unit target = GetSpellTargetUnit()
    if GetUnitTypeId(caster) == 'n016' then
        StunUnitTimed(target, 1.)
        UnitDamageTarget(caster, target, 75., false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
    endif
    if GetUnitTypeId(caster) == 'n018' then
        StunUnitTimed(target, 1.5)
        UnitDamageTarget(caster, target, 125., false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
    endif
    DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Human\\StormBolt\\StormBoltMissile.mdl", target, "chest"))
endfunction

function Trig_Bash_Attack_Conditions returns boolean
    return GetSpellAbilityId() == 'A0FD'
endfunction

function InitTrig_Bash_Attack
    integer index = 0
    gg_trg_Bash_Attack = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Bash_Attack, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Bash_Attack, Condition(function Trig_Bash_Attack_Conditions))
    TriggerAddAction(gg_trg_Bash_Attack, function Trig_Bash_Attack_Actions)
endfunction
