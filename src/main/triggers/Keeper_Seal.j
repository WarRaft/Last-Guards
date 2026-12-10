trigger gg_trg_Keeper_Seal = null

function Trig_Keeper_Seal_Periodic_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    unit target = LoadUnitHandle(udg_hash, h, 2)
    unit dammi = LoadUnitHandle(udg_hash, h, 3)
    effect ef
    integer wait = LoadInteger(udg_hash, h, 7)
    real angle = LoadReal(udg_hash, h, 8)
    integer bonushp
    integer bonusregen
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    real xt = x + 125. * Cos(angle * bj_DEGTORAD)
    real yt = y + 125. * Sin(angle * bj_DEGTORAD)
    if wait > 0 and GetUnitState(target, UNIT_STATE_LIFE) > .405 and GetUnitState(caster, UNIT_STATE_LIFE) > .405 then
        wait = wait - 1
        SaveInteger(udg_hash, h, 7, wait)
        angle = angle + 5.
        SaveReal(udg_hash, h, 8, angle)
        SetUnitPosition(dammi, xt, yt)
    else
        bonushp = LoadInteger(udg_hash, h, 5)
        bonusregen = LoadInteger(udg_hash, h, 6)
        SetUnitMaxState(caster, UNIT_STATE_MAX_LIFE, -bonushp)
        SetUnitLifeAndManaRegeneration(caster, "life", -bonusregen)
        SaveReal(udg_hash, GetHandleId(target), 'n', .0)
        SaveUnitHandle(udg_hash, GetHandleId(target), 'o', null)
        ef = LoadEffectHandle(udg_hash, h, 4)
        DestroyEffect(ef)
        ef = LoadEffectHandle(udg_hash, h, $B)
        DestroyEffect(ef)
        KillUnit(dammi)
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    endif
endfunction

function Trig_Keeper_Seal_Actions
    unit caster = GetSpellAbilityUnit()
    unit target = GetSpellTargetUnit()
    real x
    real y
    timer t
    integer h
    player p = GetOwningPlayer(caster)
    unit dammi
    effect ef
    integer lvl = GetUnitAbilityLevel(caster, 'A0M7')
    integer bonushp
    integer bonusregen
    real resist
    integer wait
    real angle
    integer hcaster = GetHandleId(caster)
    effect hammeref
    if LoadReal(udg_hash, GetHandleId(target), 'n') > .0 then
        UnitRemoveAbility(caster, 'A0M7')
        UnitAddAbility(caster, 'A0M7')
        SetUnitAbilityLevel(caster, 'A0M7', lvl)
        SetUnitState(caster, UNIT_STATE_MANA, GetUnitState(caster, UNIT_STATE_MANA) + 120. + 5. * lvl)
        SimError(p, "На этого воина уже наложена печать хранителя.")
    else
        t = CreateTimer()
        h = GetHandleId(t)
        x = GetUnitX(caster)
        y = GetUnitY(caster)
        bonushp = 'd' + 50 * lvl
        resist = .1 * lvl + .3
        wait = 500
        angle = 270.
        SetUnitMaxState(caster, UNIT_STATE_MAX_LIFE, bonushp)
        bonusregen = R2I(GetUnitState(caster, UNIT_STATE_MAX_LIFE) * (.005 + .005 * lvl))
        SetUnitLifeAndManaRegeneration(caster, "life", bonusregen)
        SaveReal(udg_hash, GetHandleId(target), 'n', resist)
        SaveUnitHandle(udg_hash, GetHandleId(target), 'o', caster)
        dammi = CreateUnit(p, 'h00U', x, y, .0)
        UnitAddAbility(dammi, 'Amrf')
        UnitRemoveAbility(dammi, 'Amrf')
        ef = AddSpecialEffectTarget("Effects\\OrbLightX.mdx", dammi, "chest")
        SaveEffectHandle(udg_hash, h, 4, ef)
        ef = AddSpecialEffectTarget("Effects\\HolyArmor.MDX", target, "chest")
        SaveEffectHandle(udg_hash, h, $B, ef)
        if GetRandomInt(1, 'd') <= 6 + GetUnitAbilityLevel(caster, 'A0M8') * 4 and GetUnitAbilityLevel(caster, 'A0M8') > 0 and LoadBoolean(udg_hash, hcaster, 'q') == false then
            SaveReal(udg_hash, hcaster, 'p', .0)
            SaveBoolean(udg_hash, hcaster, 'q', true)
            hammeref = AddSpecialEffectTarget("Abilities\\Spells\\Human\\slow\\slowtarget.mdl", caster, "weapon")
            SaveEffectHandle(udg_hash, hcaster, 'r', hammeref)
            hammeref = AddSpecialEffectTarget("Effects\\LifeHigh.mdx", caster, "weapon")
            SaveEffectHandle(udg_hash, hcaster, 's', hammeref)
        endif
        SaveUnitHandle(udg_hash, h, 1, caster)
        SaveUnitHandle(udg_hash, h, 2, target)
        SaveUnitHandle(udg_hash, h, 3, dammi)
        SaveInteger(udg_hash, h, 5, bonushp)
        SaveInteger(udg_hash, h, 6, bonusregen)
        SaveInteger(udg_hash, h, 7, wait)
        SaveReal(udg_hash, h, 8, angle)
        TimerStart(t, .03, true, function Trig_Keeper_Seal_Periodic_Actions)
    endif
endfunction

function Trig_Keeper_Seal_Conditions returns boolean
    return GetSpellAbilityId() == 'A0M7'
endfunction

function InitTrig_Keeper_Seal
    integer index = 0
    gg_trg_Keeper_Seal = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Keeper_Seal, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Keeper_Seal, Condition(function Trig_Keeper_Seal_Conditions))
    TriggerAddAction(gg_trg_Keeper_Seal, function Trig_Keeper_Seal_Actions)
endfunction
