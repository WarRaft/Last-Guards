trigger gg_trg_Guardian_Angel = null

function Trig_Guardian_Angel_10sec_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    group gheal = LoadGroupHandle(udg_hash, h, 1)
    integer adddamage = LoadInteger(udg_hash, h, 2)
    integer addarmor = LoadInteger(udg_hash, h, 3)
    effect ef = LoadEffectHandle(udg_hash, h, 4)
    integer liferegen = LoadInteger(udg_hash, h, 5)
    unit Picked
    DestroyEffect(ef)
    ef = null
    loop
        Picked = FirstOfGroup(gheal)
        exitwhen Picked == null
        ef = LoadEffectHandle(udg_hash, GetHandleId(Picked), 66)
        if ef != null then
            DestroyEffect(ef)
            ef = null
        endif
        SetAttackAbilityLevel(Picked, -adddamage)
        SetArmorAbilityLevel(Picked, -addarmor)
        SetUnitLifeAndManaRegeneration(Picked, "life", -liferegen)
        UnitRemoveAbility(Picked, 'A0AD')
        GroupRemoveUnit(gheal, Picked)
        SaveEffectHandle(udg_hash, GetHandleId(Picked), 66, null)
        SaveReal(udg_hash, GetHandleId(Picked), 65, .0)
    endloop
    FlushChildHashtable(udg_hash, h)
    DestroyTimer(t)
    GroupClear(gheal)
    DestroyGroup(gheal)
endfunction

function Trig_Guardian_Angel_Actions
    unit caster = GetSpellAbilityUnit()
    player p = GetOwningPlayer(caster)
    integer lvl = GetUnitAbilityLevel(caster, 'A0AE')
    integer lvlup = GetUnitAbilityLevel(caster, 'A0Q3')
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    group g = CreateGroup()
    group gheal = CreateGroup()
    unit Picked
    integer adddamage
    integer addarmor
    real shield
    integer liferegen
    effect ef
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    real aoe
    if lvl > 0 then
        adddamage = 40 * lvl + $A
        addarmor = 7 * lvl + 3
        shield = 300. * lvl + 100.
        liferegen = lvl * $C + 4
        aoe = 750.
    endif
    if lvlup > 0 then
        adddamage = 40 * lvlup + $A
        addarmor = 7 * lvlup + 3
        shield = 450. * lvlup + 150.
        liferegen = lvlup * $C + 4
        aoe = 999999.
    endif
    ef = AddSpecialEffectTarget("Abilities\\Spells\\NightElf\\Tranquility\\Tranquility.mdl", caster, "origin")
    SaveEffectHandle(udg_hash, h, 4, ef)
    GroupEnumUnitsInRange(g, x, y, aoe, null)
    loop
        Picked = FirstOfGroup(g)
        exitwhen Picked == null
        if GetUnitState(Picked, UNIT_STATE_LIFE) > .405 and IsUnitAlly(Picked, p) and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
            ef = AddSpecialEffectTarget("war3mapImported\\Retribution.mdx", Picked, "origin")
            SaveEffectHandle(udg_hash, GetHandleId(Picked), 66, ef)
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Human\\Resurrect\\ResurrectCaster.mdl", Picked, "origin"))
            GroupAddUnit(gheal, Picked)
            UnitAddAbility(Picked, 'A0AD')
            SetAttackAbilityLevel(Picked, adddamage)
            SetArmorAbilityLevel(Picked, addarmor)
            SetUnitLifeAndManaRegeneration(Picked, "life", liferegen)
            SaveReal(udg_hash, GetHandleId(Picked), 65, shield)
        endif
        GroupRemoveUnit(g, Picked)
    endloop
    SaveGroupHandle(udg_hash, h, 1, gheal)
    SaveInteger(udg_hash, h, 2, adddamage)
    SaveInteger(udg_hash, h, 3, addarmor)
    SaveInteger(udg_hash, h, 5, liferegen)
    TimerStart(t, 12., false, function Trig_Guardian_Angel_10sec_Actions)
    GroupClear(g)
    DestroyGroup(g)
endfunction

function Trig_Guardian_Angel_Conditions returns boolean
    return GetSpellAbilityId() == 'A0AE' or GetSpellAbilityId() == 'A0Q3'
endfunction

function InitTrig_Guardian_Angel
    integer index = 0
    gg_trg_Guardian_Angel = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Guardian_Angel, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Guardian_Angel, Condition(function Trig_Guardian_Angel_Conditions))
    TriggerAddAction(gg_trg_Guardian_Angel, function Trig_Guardian_Angel_Actions)
endfunction
