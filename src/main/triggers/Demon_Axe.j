trigger gg_trg_Demon_Axe = null

function Trig_Demon_Axe_Remove_Stregnth_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    UnitRemoveAbility(caster, 'A0J2')
    DestroyTimer(t)
    FlushChildHashtable(udg_hash, h)
endfunction

function Trig_Demon_Axe_Actions
    unit caster = GetSpellAbilityUnit()
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    unit dammi = CreateUnit(GetOwningPlayer(caster), 'h00U', GetUnitX(caster), GetUnitY(caster), .0)
    UnitApplyTimedLife(dammi, 'BTLF', 1.)
    UnitAddAbility(dammi, 'A0IW')
    IssueTargetOrderById(dammi, $D00F1, caster)
    UnitAddAbility(caster, 'A0J2')
    SaveUnitHandle(udg_hash, h, 1, caster)
    TimerStart(t, 35., false, function Trig_Demon_Axe_Remove_Stregnth_Actions)
endfunction

function Trig_Demon_Axe_Conditions returns boolean
    return GetSpellAbilityId() == 'A0J1'
endfunction

function InitTrig_Demon_Axe
    integer index = 0
    gg_trg_Demon_Axe = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Demon_Axe, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Demon_Axe, Condition(function Trig_Demon_Axe_Conditions))
    TriggerAddAction(gg_trg_Demon_Axe, function Trig_Demon_Axe_Actions)
endfunction
