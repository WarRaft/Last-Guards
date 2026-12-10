trigger gg_trg_Beorn_Push = null

function Trig_Beorn_Push_Actions
    unit caster = GetSpellAbilityUnit()
    unit target = GetSpellTargetUnit()
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    real xt = GetUnitX(target)
    real yt = GetUnitY(target)
    real angle = bj_RADTODEG * Atan2(yt - y, xt - x)
    unit dammi
    UnitDamageTarget(caster, target, 65. + 15. * CountPlayersInForceBJ(udg_IGRAET), false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
    MoveUnit(target, .5, 800., 1200., angle, .0, true)
    dammi = CreateUnit(GetOwningPlayer(caster), 'h00U', x, y, .0)
    UnitApplyTimedLife(dammi, 'BTLF', 1.)
    UnitAddAbility(dammi, 'A0OG')
    IssueTargetOrderById(dammi, $D006B, target)
endfunction

function Trig_Beorn_Push_Conditions returns boolean
    return GetSpellAbilityId() == 'A0OF'
endfunction

function InitTrig_Beorn_Push
    integer index = 0
    gg_trg_Beorn_Push = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Beorn_Push, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Beorn_Push, Condition(function Trig_Beorn_Push_Conditions))
    TriggerAddAction(gg_trg_Beorn_Push, function Trig_Beorn_Push_Actions)
endfunction
