trigger gg_trg_Healer_Staff = null

function Trig_Healer_Staff_Actions
    unit target = GetSpellTargetUnit()
    SetUnitState(target, UNIT_STATE_LIFE, GetUnitState(target, UNIT_STATE_LIFE) + 150. + 2. * GetHeroInt(GetSpellAbilityUnit(), true))
    DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Human\\HolyBolt\\HolyBoltSpecialArt.mdl", target, "origin"))
    DestroyEffectWithWait(AddSpecialEffectTarget("Abilities\\Spells\\Human\\Heal\\HealTarget.mdl", target, "origin"), 2.)
endfunction

function Trig_Healer_Staff_Conditions returns boolean
    return GetSpellAbilityId() == 'A0IM'
endfunction

function InitTrig_Healer_Staff
    integer index = 0
    gg_trg_Healer_Staff = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Healer_Staff, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Healer_Staff, Condition(function Trig_Healer_Staff_Conditions))
    TriggerAddAction(gg_trg_Healer_Staff, function Trig_Healer_Staff_Actions)
endfunction
