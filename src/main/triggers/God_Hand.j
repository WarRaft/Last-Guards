trigger gg_trg_God_Hand = null

function Trig_God_Hand_Remove_Bonus_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit target = LoadUnitHandle(udg_hash, h, 1)
    integer regen = LoadInteger(udg_hash, h, 2)
    effect ef = LoadEffectHandle(udg_hash, h, 3)
    integer stage = LoadInteger(udg_hash, h, 4)
    if stage == 0 then
        SaveReal(udg_hash, GetHandleId(target), 't', .0)
        SetUnitLifeAndManaRegeneration(target, "life", -regen)
        DestroyEffect(AddSpecialEffectTarget("Effects\\DivineRage.mdl", target, "origin"))
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    else
        DestroyEffect(ef)
        SaveInteger(udg_hash, h, 4, 0)
        TimerStart(t, 4.5, false, function Trig_God_Hand_Remove_Bonus_Actions)
    endif
endfunction

function Trig_God_Hand_periodic_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    unit target = LoadUnitHandle(udg_hash, h, 2)
    real heal
    real mana
    integer wait = LoadInteger(udg_hash, h, 5)
    integer delay = LoadInteger(udg_hash, h, 6)
    real hpc = GetUnitState(caster, UNIT_STATE_LIFE)
    real hpt = GetUnitState(target, UNIT_STATE_LIFE)
    boolean alife
    integer regen
    integer order = GetUnitCurrentOrder(caster)
    integer orderId
    timer tbonus
    integer hbonus
    effect ef
    orderId = $D0079
    if orderId == 0 then
        orderId = UnitId("blizzard")
    endif
    if hpc > .405 and hpt > .405 then
        alife = true
    else
        alife = false
    endif
    if order == orderId and wait > 0 and alife then
        wait = wait - 1
        SaveInteger(udg_hash, h, 5, wait)
    else
        if wait == 0 and delay == $A and alife then
            DestroyEffect(AddSpecialEffectTarget("Effects\\HolyAwakening.mdl", target, "origin"))
        endif
        if wait <= 0 and delay > 0 and alife then
            delay = delay - 1
            SaveInteger(udg_hash, h, 6, delay)
        endif
        if wait == 0 and delay == 0 and hpt > .405 then
            heal = LoadReal(udg_hash, h, 3)
            mana = LoadReal(udg_hash, h, 4)
            regen = LoadInteger(udg_hash, h, 7)
            SetUnitState(target, UNIT_STATE_LIFE, GetUnitState(target, UNIT_STATE_LIFE) + heal)
            SetUnitState(target, UNIT_STATE_MANA, GetUnitState(target, UNIT_STATE_MANA) + mana)
            DestroyEffect(AddSpecialEffectTarget("Effects\\MegaHeal.mdx", target, "origin"))
            DestroyEffectWithWait(AddSpecialEffectTarget("Abilities\\Spells\\Human\\Heal\\HealTarget.mdl", target, "origin"), 2.)
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Items\\AIma\\AImaTarget.mdl", target, "origin"))
            SetUnitLifeAndManaRegeneration(target, "life", regen)
            tbonus = CreateTimer()
            hbonus = GetHandleId(tbonus)
            ef = AddSpecialEffectTarget("Effects\\HolyAurora.mdl", target, "origin")
            SaveUnitHandle(udg_hash, hbonus, 1, target)
            SaveInteger(udg_hash, hbonus, 2, regen)
            SaveEffectHandle(udg_hash, hbonus, 3, ef)
            SaveInteger(udg_hash, hbonus, 4, 1)
            TimerStart(tbonus, 2.5, false, function Trig_God_Hand_Remove_Bonus_Actions)
        endif
        if (order != orderId and wait > 0) or (wait <= 0 and delay <= 0) then
            RemoveUnit(LoadUnitHandle(udg_hash, GetHandleId(caster), 'u'))
            FlushChildHashtable(udg_hash, h)
            DestroyTimer(t)
        endif
    endif
endfunction

function Trig_God_Hand_Actions
    unit caster = GetSpellAbilityUnit()
    unit target = GetSpellTargetUnit()
    integer lvl = GetUnitAbilityLevel(caster, 'A0MA')
    real heal = GetUnitState(target, UNIT_STATE_MAX_LIFE) * (.1 + .1 * lvl) + (100. + 125. * lvl)
    real mana = GetUnitState(target, UNIT_STATE_MAX_MANA) * (.1 + .1 * lvl) + (50. + 75. * lvl)
    integer regen
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    integer wait = 70 - lvl * $A
    integer delay = $A
    real fastresp = .05 + .15 * lvl
    integer hcaster = GetHandleId(caster)
    effect hammeref
    if IsUnitType(target, UNIT_TYPE_HERO) then
        regen = R2I((GetHeroStr(caster, true) + GetHeroStr(target, true)) * (.1 + .1 * lvl))
    else
        regen = R2I(GetHeroStr(caster, true) * (.1 + .1 * lvl))
    endif
    if GetRandomInt(1, 'd') <= 6 + GetUnitAbilityLevel(caster, 'A0M8') * 4 and GetUnitAbilityLevel(caster, 'A0M8') > 0 and LoadBoolean(udg_hash, hcaster, 'q') == false then
        SaveReal(udg_hash, hcaster, 'p', .0)
        SaveBoolean(udg_hash, hcaster, 'q', true)
        hammeref = AddSpecialEffectTarget("Abilities\\Spells\\Human\\slow\\slowtarget.mdl", caster, "weapon")
        SaveEffectHandle(udg_hash, hcaster, 'r', hammeref)
        hammeref = AddSpecialEffectTarget("Effects\\LifeHigh.mdx", caster, "weapon")
        SaveEffectHandle(udg_hash, hcaster, 's', hammeref)
    endif
    SaveReal(udg_hash, GetHandleId(target), 't', fastresp)
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveUnitHandle(udg_hash, h, 2, target)
    SaveReal(udg_hash, h, 3, heal)
    SaveReal(udg_hash, h, 4, mana)
    SaveInteger(udg_hash, h, 5, wait)
    SaveInteger(udg_hash, h, 6, delay)
    SaveInteger(udg_hash, h, 7, regen)
    DestroyEffect(AddSpecialEffectTarget("Effects\\Consecrate.mdl", caster, "origin"))
    DestroyEffect(AddSpecialEffectTarget("Effects\\Consecrate.mdl", target, "origin"))
    TimerStart(t, .05, true, function Trig_God_Hand_periodic_Actions)
    AddProgressBar(caster, 185. + 3. * lvl, .9 + .1 * lvl, wait * .05, false, true, 'u', $F8, $9A, 0)
endfunction

function Trig_God_Hand_Conditions returns boolean
    return GetSpellAbilityId() == 'A0MA'
endfunction

function InitTrig_God_Hand
    integer index = 0
    gg_trg_God_Hand = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_God_Hand, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_God_Hand, Condition(function Trig_God_Hand_Conditions))
    TriggerAddAction(gg_trg_God_Hand, function Trig_God_Hand_Actions)
endfunction
