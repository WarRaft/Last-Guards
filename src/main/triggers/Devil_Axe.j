trigger gg_trg_Devil_Axe = null

function Trig_Devil_Axe_Remove_Stregnth_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    integer strenght = LoadInteger(udg_hash, GetHandleId(caster), 'd')
    effect ef
    SetHeroStr(caster, GetHeroStr(caster, false) - strenght, true)
    ef = LoadEffectHandle(udg_hash, h, 2)
    DestroyEffect(ef)
    ef = LoadEffectHandle(udg_hash, h, 3)
    DestroyEffect(ef)
    SaveBoolean(udg_hash, GetHandleId(caster), 99, false)
    SaveInteger(udg_hash, GetHandleId(caster), 'd', 0)
    DestroyTimer(t)
    FlushChildHashtable(udg_hash, h)
endfunction

function Trig_Devil_Axe_Actions
    unit caster = GetSpellAbilityUnit()
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    unit dammi = CreateUnit(GetOwningPlayer(caster), 'h00U', GetUnitX(caster), GetUnitY(caster), .0)
    effect ef
    UnitApplyTimedLife(dammi, 'BTLF', 1.)
    UnitAddAbility(dammi, 'A0LT')
    IssueTargetOrderById(dammi, $D00F1, caster)
    SaveUnitHandle(udg_hash, h, 1, caster)
    ef = AddSpecialEffectTarget("Effects\\EvilMissileofShadowyDOOMV2.mdx", caster, "weapon")
    SaveEffectHandle(udg_hash, h, 2, ef)
    ef = AddSpecialEffectTarget("Effects\\BloodCloudTarget.mdx", caster, "overhead")
    SaveEffectHandle(udg_hash, h, 3, ef)
    SaveBoolean(udg_hash, GetHandleId(caster), 99, true)
    TimerStart(t, 30., false, function Trig_Devil_Axe_Remove_Stregnth_Actions)
endfunction

function Trig_Devil_Axe_Conditions returns boolean
    return GetSpellAbilityId() == 'A0LS'
endfunction

function InitTrig_Devil_Axe
    integer index = 0
    gg_trg_Devil_Axe = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Devil_Axe, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Devil_Axe, Condition(function Trig_Devil_Axe_Conditions))
    TriggerAddAction(gg_trg_Devil_Axe, function Trig_Devil_Axe_Actions)
endfunction
