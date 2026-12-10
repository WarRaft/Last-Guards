trigger gg_trg_set_fire = null

function firess returns boolean
    return GetSpellAbilityId() == 'A0GZ' and GetUnitAbilityLevel(GetSpellAbilityUnit(), 'A0GZ') == 1
endfunction

function timeout15
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    integer wait = LoadInteger(udg_hash, h, 42)
    unit u = LoadUnitHandle(udg_hash, h, 41)
    unit z = LoadUnitHandle(udg_hash, h, 43)
    texttag txt
    if wait > 0 and GetUnitAbilityLevel(u, 'A09Y') == 1 then
        wait = wait - 1
        txt = CreateTextTagUnitBJ(I2S(1 * GetUnitAbilityLevel(u, 'A0GZ')), u, 0, 16, 'd', $A, $A, 0)
        SetTextTagPermanent(txt, false)
        SetTextTagVelocityBJ(txt, 64, 90)
        SetTextTagLifespan(txt, .6)
        SaveInteger(udg_hash, h, 42, wait)
        SetUnitAnimation(u, "Spell")
        SetUnitAbilityLevel(u, 'A0GZ', GetUnitAbilityLevel(u, 'A0GZ') + 1)
    else
        IssueTargetOrderById(u, $D02B6, z)
        UnitRemoveAbility(u, 'A09Y')
        PauseUnit(u, false)
        SetUnitAnimation(u, "stand")
        DestroyTimer(t)
        FlushChildHashtable(udg_hash, h)
    endif
endfunction

function fires
    unit u = GetSpellAbilityUnit()
    unit z = GetSpellTargetUnit()
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    integer wait = 4
    PauseUnit(u, true)
    TimerStart(t, .9, true, function timeout15)
    SaveInteger(udg_hash, h, 42, wait)
    SaveUnitHandle(udg_hash, h, 41, u)
    SaveUnitHandle(udg_hash, h, 43, z)
    UnitAddAbility(u, 'A09Y')
endfunction

function InitTrig_set_fire
    gg_trg_set_fire = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_set_fire, EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_set_fire, Condition(function firess))
    TriggerAddAction(gg_trg_set_fire, function fires)
endfunction
