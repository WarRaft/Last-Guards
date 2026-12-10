trigger gg_trg_Fighting_Impact = null

function Trig_Fighting_Impact_14sec_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit target = LoadUnitHandle(udg_hash, h, 1)
    integer as = LoadInteger(udg_hash, h, 2)
    effect ef
    group g = CreateGroup()
    unit Picked
    player p = GetOwningPlayer(target)
    real damage = LoadReal(udg_hash, GetHandleId(target), $96)
    unit caster = LoadUnitHandle(udg_hash, GetHandleId(target), $97)
    DestroyEffect(AddSpecialEffect("Effects\\LightNova.mdl", GetUnitX(target), GetUnitY(target)))
    DestroyEffect(AddSpecialEffectTarget("Effects\\DivineRage.mdx", target, "origin"))
    GroupEnumUnitsInRange(g, GetUnitX(target), GetUnitY(target), 500., null)
    loop
        Picked = FirstOfGroup(g)
        exitwhen Picked == null
        if IsUnitEnemy(Picked, p) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
            DestroyEffect(AddSpecialEffectTarget("Effects\\DivineRage.mdx", Picked, "origin"))
            UnitDamageTarget(caster, Picked, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
        endif
        GroupRemoveUnit(g, Picked)
    endloop
    SetAttackSpeedAbilityLevel(target, -as)
    ef = LoadEffectHandle(udg_hash, h, 4)
    DestroyEffect(ef)
    ef = LoadEffectHandle(udg_hash, h, 5)
    DestroyEffect(ef)
    ef = LoadEffectHandle(udg_hash, h, 6)
    DestroyEffect(ef)
    SaveReal(udg_hash, GetHandleId(target), $93, .0)
    SaveInteger(udg_hash, GetHandleId(target), $94, 0)
    SaveTimerHandle(udg_hash, GetHandleId(target), $95, null)
    FlushChildHashtable(udg_hash, h)
    DestroyTimer(t)
    DestroyGroup(g)
endfunction

function Trig_Fighting_Impact_Actions
    unit caster = GetSpellAbilityUnit()
    integer lvl = GetUnitAbilityLevel(caster, 'A0P6')
    unit target = GetSpellTargetUnit()
    integer as = 20 * lvl + $A
    real shield = 75. * lvl
    real damage = 40 * lvl
    effect ef
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    timer t2
    integer h2
    string smainstat = LoadStr(udg_hash, GetUnitTypeId(target), 70)
    if LoadTimerHandle(udg_hash, GetHandleId(target), $95) != null then
        t2 = LoadTimerHandle(udg_hash, GetHandleId(target), $95)
        h2 = GetHandleId(t2)
        ef = LoadEffectHandle(udg_hash, h2, 4)
        DestroyEffect(ef)
        ef = LoadEffectHandle(udg_hash, h2, 5)
        DestroyEffect(ef)
        ef = LoadEffectHandle(udg_hash, h2, 6)
        DestroyEffect(ef)
        SetAttackSpeedAbilityLevel(target, -LoadInteger(udg_hash, GetHandleId(target), $94))
        FlushChildHashtable(udg_hash, h2)
        DestroyTimer(t2)
    endif
    if smainstat == "str" then
        shield = shield + (.2 + .3 * lvl * GetHeroStr(target, true))
    endif
    if smainstat == "agi" then
        shield = shield + (.2 + .3 * lvl * GetHeroAgi(target, true))
    endif
    if smainstat == "int" then
        shield = shield + (.2 + .3 * lvl * GetHeroInt(target, true))
    endif
    ef = AddSpecialEffectTarget("Effects\\LifeHigh.mdx", target, "weapon")
    SaveEffectHandle(udg_hash, h, 5, ef)
    ef = AddSpecialEffectTarget("Abilities\\Spells\\Human\\DivineShield\\DivineShieldTarget.mdl", target, "origin")
    SaveEffectHandle(udg_hash, h, 6, ef)
    SetAttackSpeedAbilityLevel(target, as)
    SaveReal(udg_hash, GetHandleId(target), $93, shield)
    SaveInteger(udg_hash, GetHandleId(target), $94, as)
    SaveTimerHandle(udg_hash, GetHandleId(target), $95, t)
    SaveReal(udg_hash, GetHandleId(target), $96, damage)
    SaveUnitHandle(udg_hash, GetHandleId(target), $97, caster)
    SaveUnitHandle(udg_hash, h, 1, target)
    SaveInteger(udg_hash, h, 2, as)
    TimerStart(t, 14., false, function Trig_Fighting_Impact_14sec_Actions)
endfunction

function Trig_Fighting_Impact_Conditions returns boolean
    return GetSpellAbilityId() == 'A0P6'
endfunction

function InitTrig_Fighting_Impact
    integer index = 0
    gg_trg_Fighting_Impact = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Fighting_Impact, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Fighting_Impact, Condition(function Trig_Fighting_Impact_Conditions))
    TriggerAddAction(gg_trg_Fighting_Impact, function Trig_Fighting_Impact_Actions)
endfunction
