trigger gg_trg_Novice_Amulet = null

function Trig_Novice_Amulet_Conditions returns boolean
    return GetSpellAbilityId() == 'A0AI'
endfunction

function Trig_Novice_Amulet_Actions
    SetUnitManaBJ(GetSpellAbilityUnit(), GetUnitStateSwap(UNIT_STATE_MANA, GetSpellAbilityUnit()) + 75.)
endfunction

function InitTrig_Novice_Amulet
    gg_trg_Novice_Amulet = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Novice_Amulet, EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Novice_Amulet, Condition(function Trig_Novice_Amulet_Conditions))
    TriggerAddAction(gg_trg_Novice_Amulet, function Trig_Novice_Amulet_Actions)
endfunction
