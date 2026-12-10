trigger gg_trg_Illusory_Attack = null

function Trig_Illusory_Attack_Actions
    unit caster = GetSpellAbilityUnit()
    unit target = GetSpellTargetUnit()
    real angle = GetRandomReal(.0, 360.)
    real x = GetUnitX(target) + 50. * Cos(angle * bj_DEGTORAD)
    real y = GetUnitY(target) + 50. * Sin(angle * bj_DEGTORAD)
    integer lvl = GetUnitAbilityLevel(caster, 'A0F5')
    real damage = GetHeroAgi(caster, true) * (.25 * lvl + .5) + (lvl * 25 + $F)
    unit dammi = CreateUnit(GetOwningPlayer(caster), 'h00U', x, y, .0)
    unit dammi2 = CreateUnit(GetOwningPlayer(caster), 'h00U', x, y, .0)
    SaveUnitHandle(udg_hash, GetHandleId(dammi), 4, target)
    SaveBoolean(udg_hash, GetHandleId(dammi), 5, true)
    SaveReal(udg_hash, GetHandleId(dammi), 6, angle + 180.)
    SetUnitPosition(caster, x, y)
    UnitApplyTimedLife(dammi2, 'BTLF', 1.)
    UnitAddAbility(dammi2, 'A0F7')
    SetUnitAbilityLevel(dammi2, 'A0F7', lvl)
    IssueTargetOrderById(dammi2, $D007F, target)
    UnitApplyTimedLife(dammi, 'BTLF', 1.)
    UnitAddAbility(dammi, 'A0AY')
    SetUnitAbilityLevel(dammi, 'A0AY', 1 + GetUnitAbilityLevel(caster, 'A0F2'))
    IssueTargetOrderById(dammi, $D0132, caster)
    DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Undead\\FreezingBreath\\FreezingBreathMissile.mdl", target, "origin"))
    DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Undead\\FreezingBreath\\FreezingBreathMissile.mdl", target, "chest"))
    DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Undead\\FreezingBreath\\FreezingBreathMissile.mdl", target, "overhead"))
    UnitDamageTarget(caster, target, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
    IssueTargetOrderById(caster, $D000F, target)
endfunction

function Trig_Illusory_Attack_Conditions returns boolean
    return GetSpellAbilityId() == 'A0F5'
endfunction

function InitTrig_Illusory_Attack
    integer index = 0
    gg_trg_Illusory_Attack = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Illusory_Attack, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Illusory_Attack, Condition(function Trig_Illusory_Attack_Conditions))
    TriggerAddAction(gg_trg_Illusory_Attack, function Trig_Illusory_Attack_Actions)
endfunction
