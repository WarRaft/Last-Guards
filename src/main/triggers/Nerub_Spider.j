trigger gg_trg_Nerub_Spider = null

function Trig_Nerub_Spider_Actions
    unit caster = GetSpellAbilityUnit()
    real xt
    player p = GetOwningPlayer(caster)
    real yt
    location loc
    unit target = GetSpellTargetUnit()
    unit dammi
    if target != null then
        xt = GetUnitX(target)
        yt = GetUnitY(target)
    else
        loc = GetSpellTargetLoc()
        xt = GetLocationX(loc)
        yt = GetLocationY(loc)
    endif
    dammi = CreateUnit(p, 'n00Z', xt, yt, GetRandomReal(.0, 360.))
    IssuePointOrderById(dammi, $D000F, GetRectCenterX(gg_rct_cast_magi), GetRectCenterY(gg_rct_cast_magi))
    dammi = CreateUnit(p, 'n00Z', xt, yt, GetRandomReal(.0, 360.))
    IssuePointOrderById(dammi, $D000F, GetRectCenterX(gg_rct_cast_magi), GetRectCenterY(gg_rct_cast_magi))
    RemoveLocation(loc)
endfunction

function Trig_Nerub_Spider_Conditions returns boolean
    return GetSpellAbilityId() == 'A08U'
endfunction

function InitTrig_Nerub_Spider
    integer index = 0
    gg_trg_Nerub_Spider = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Nerub_Spider, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Nerub_Spider, Condition(function Trig_Nerub_Spider_Conditions))
    TriggerAddAction(gg_trg_Nerub_Spider, function Trig_Nerub_Spider_Actions)
endfunction
