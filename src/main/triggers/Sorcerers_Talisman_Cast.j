trigger gg_trg_Sorcerers_Talisman_Cast = null

function Trig_Sorcerers_Talisman_Cast_Actions
    udg_Temp_Unit = GetSpellTargetUnit()
endfunction

function Trig_Sorcerers_Talisman_Cast_Conditions returns boolean
    return GetSpellAbilityId() == 'A0LW' or GetSpellAbilityId() == 'A0LZ' or GetSpellAbilityId() == 'A0M0' or GetSpellAbilityId() == 'A0M1'
endfunction

function InitTrig_Sorcerers_Talisman_Cast
    integer index = 0
    gg_trg_Sorcerers_Talisman_Cast = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Sorcerers_Talisman_Cast, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Sorcerers_Talisman_Cast, Condition(function Trig_Sorcerers_Talisman_Cast_Conditions))
    TriggerAddAction(gg_trg_Sorcerers_Talisman_Cast, function Trig_Sorcerers_Talisman_Cast_Actions)
endfunction
