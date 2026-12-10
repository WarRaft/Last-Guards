trigger gg_trg_Skill_Gertva = null

function Trig_Skill_Gertva_Conditions returns boolean
    integer id = GetUnitTypeId(GetSpellTargetUnit())
    return GetSpellAbilityId() == 'A06X' and IsUnitIllusion(GetSpellTargetUnit()) == false and id == 'H01I' or id == 'h017' or id == 'h01D' or id == 'h01E' or id == 'h01F' or id == 'h01G' or id == 'h01H'
endfunction

function Trig_Skill_Gertva_Actions
    DestroyEffect(AddSpecialEffectTarget("units\\human\\WaterElemental\\WaterElemental.mdl", GetSpellTargetUnit(), "chest"))
    SetUnitState(GetSpellTargetUnit(), UNIT_STATE_LIFE, GetUnitState(GetSpellTargetUnit(), UNIT_STATE_LIFE) + .66 * GetUnitState(GetSpellAbilityUnit(), UNIT_STATE_LIFE) + .1 * GetUnitState(GetSpellTargetUnit(), UNIT_STATE_MAX_LIFE))
    KillUnit(GetSpellAbilityUnit())
endfunction

function InitTrig_Skill_Gertva
    integer index = 0
    gg_trg_Skill_Gertva = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Skill_Gertva, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Skill_Gertva, Condition(function Trig_Skill_Gertva_Conditions))
    TriggerAddAction(gg_trg_Skill_Gertva, function Trig_Skill_Gertva_Actions)
endfunction
