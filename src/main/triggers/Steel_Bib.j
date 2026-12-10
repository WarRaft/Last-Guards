trigger gg_trg_Steel_Bib = null

function Trig_Steel_Bib_Remove_Buffs_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Human\\Defend\\DefendCaster.mdl", caster, "origin"))
    SetArmorAbilityLevel(caster, -20)
    FlushChildHashtable(udg_hash, h)
    DestroyTimer(t)
endfunction

function Trig_Steel_Bib_Actions
    unit caster = GetSpellAbilityUnit()
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    unit dammi = CreateUnit(GetOwningPlayer(caster), 'h00U', x, y, .0)
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    UnitApplyTimedLife(dammi, 'BTLF', 1.)
    UnitAddAbility(dammi, 'A0L5')
    IssueTargetOrderById(dammi, $D006B, caster)
    DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Human\\Defend\\DefendCaster.mdl", caster, "origin"))
    SetArmorAbilityLevel(caster, 20)
    SaveUnitHandle(udg_hash, h, 1, caster)
    TimerStart(t, 7., false, function Trig_Steel_Bib_Remove_Buffs_Actions)
endfunction

function Trig_Steel_Bib_Conditions returns boolean
    return GetSpellAbilityId() == 'A0L4'
endfunction

function InitTrig_Steel_Bib
    integer index = 0
    gg_trg_Steel_Bib = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Steel_Bib, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Steel_Bib, Condition(function Trig_Steel_Bib_Conditions))
    TriggerAddAction(gg_trg_Steel_Bib, function Trig_Steel_Bib_Actions)
endfunction
