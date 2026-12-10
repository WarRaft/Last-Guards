trigger gg_trg_Curing_Light = null

function Trig_Curing_Light_Heal_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    integer wait = LoadInteger(udg_hash, h, 1)
    group gheal = LoadGroupHandle(udg_hash, h, 2)
    unit sphere = LoadUnitHandle(udg_hash, h, 3)
    integer heal = LoadInteger(udg_hash, h, 4)
    integer lvl = LoadInteger(udg_hash, h, 5)
    effect ef = LoadEffectHandle(udg_hash, h, 6)
    player p = GetOwningPlayer(sphere)
    real x = GetUnitX(sphere)
    real y = GetUnitY(sphere)
    group maingroup = CreateGroup()
    group g = CreateGroup()
    group gcurrent = CreateGroup()
    group copygheal = CreateGroup()
    unit Picked
    unit dammi
    if wait > 0 then
        wait = wait - 1
        SaveInteger(udg_hash, h, 1, wait)
        GroupEnumUnitsInRange(g, x, y, 300., null)
        loop
            Picked = FirstOfGroup(g)
            exitwhen Picked == null
            if IsUnitAlly(Picked, p) or GetOwningPlayer(Picked) == Player($D) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
                GroupAddUnit(gcurrent, Picked)
            endif
            GroupRemoveUnit(g, Picked)
        endloop
        Picked = null
        GroupAddGroup(gheal, maingroup)
        GroupAddGroup(gcurrent, maingroup)
        loop
            Picked = FirstOfGroup(maingroup)
            exitwhen Picked == null
            if IsUnitInGroup(Picked, gheal) and IsUnitInGroup(Picked, gcurrent) == false then
                GroupRemoveUnit(gheal, Picked)
                SetUnitLifeAndManaRegeneration(Picked, "life", -1 * heal)
            endif
            if IsUnitInGroup(Picked, gheal) == false and IsUnitInGroup(Picked, gcurrent) then
                GroupAddUnit(gheal, Picked)
                SetUnitLifeAndManaRegeneration(Picked, "life", heal)
            endif
            GroupRemoveUnit(maingroup, Picked)
        endloop
        SaveGroupHandle(udg_hash, h, 2, gheal)
        GroupAddGroup(gheal, copygheal)
        RandomUnitFromGroup(1, copygheal)
        Picked = FirstOfGroup(udg_GroupRandomUnitFromGroup)
        SetUnitState(Picked, UNIT_STATE_LIFE, GetUnitState(Picked, UNIT_STATE_LIFE) + lvl * .01 * GetUnitState(Picked, UNIT_STATE_MAX_LIFE))
        DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Human\\HolyBolt\\HolyBoltSpecialArt.mdl", Picked, "origin"))
    else
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
        DestroyEffect(ef)
        dammi = CreateUnit(Player($C), 'h00U', x, y, GetRandomReal(.0, 360.))
        SetUnitScale(dammi, 3.1, 3.1, 3.1)
        DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Undead\\ReplenishHealth\\ReplenishHealthCasterOverhead.mdl", dammi, "chest"))
        RemoveUnit(sphere)
        loop
            Picked = FirstOfGroup(gheal)
            exitwhen Picked == null
            SetUnitLifeAndManaRegeneration(Picked, "life", -1 * heal)
            GroupRemoveUnit(gheal, Picked)
        endloop
    endif
    GroupClear(maingroup)
    DestroyGroup(maingroup)
    GroupClear(g)
    DestroyGroup(g)
    GroupClear(gcurrent)
    DestroyGroup(gcurrent)
    GroupClear(copygheal)
    DestroyGroup(copygheal)
endfunction

function Trig_Curing_Light_Actions
    unit caster = GetSpellAbilityUnit()
    player p = GetOwningPlayer(caster)
    integer lvl = GetUnitAbilityLevel(caster, 'A0AC')
    location loc = GetSpellTargetLoc()
    real x = GetLocationX(loc)
    real y = GetLocationY(loc)
    unit sphere = CreateUnit(p, 'h01O', x, y, GetRandomReal(.0, 360.))
    group g = CreateGroup()
    group gheal = CreateGroup()
    unit Picked
    integer constheal = 8 + 8 * lvl + R2I((.06 * lvl + .06) * GetHeroInt(caster, true))
    integer wait = $C
    effect ef = AddSpecialEffectTarget("war3mapImported\\Curing_Light_Effect.mdx", sphere, "origin")
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    unit dammi = CreateUnit(p, 'h00U', x, y, GetRandomReal(.0, 360.))
    SetUnitScale(dammi, 3.1, 3.1, 3.1)
    UnitAddAbility(sphere, 'A0A8')
    SetUnitAbilityLevel(sphere, 'A0A8', lvl)
    DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Undead\\ReplenishHealth\\ReplenishHealthCasterOverhead.mdl", dammi, "chest"))
    GroupEnumUnitsInRange(g, x, y, 300., null)
    loop
        Picked = FirstOfGroup(g)
        exitwhen Picked == null
        if IsUnitAlly(Picked, p) or GetOwningPlayer(Picked) == Player($D) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
            GroupAddUnit(gheal, Picked)
            SetUnitLifeAndManaRegeneration(Picked, "life", constheal)
        endif
        GroupRemoveUnit(g, Picked)
    endloop
    SaveInteger(udg_hash, h, 1, wait)
    SaveGroupHandle(udg_hash, h, 2, gheal)
    SaveUnitHandle(udg_hash, h, 3, sphere)
    SaveInteger(udg_hash, h, 4, constheal)
    SaveInteger(udg_hash, h, 5, lvl)
    SaveEffectHandle(udg_hash, h, 6, ef)
    TimerStart(t, 1., true, function Trig_Curing_Light_Heal_Actions)
    RemoveLocation(loc)
    GroupClear(g)
    DestroyGroup(g)
endfunction

function Trig_Curing_Light_Conditions returns boolean
    return GetSpellAbilityId() == 'A0AC'
endfunction

function InitTrig_Curing_Light
    integer index = 0
    gg_trg_Curing_Light = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Curing_Light, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Curing_Light, Condition(function Trig_Curing_Light_Conditions))
    TriggerAddAction(gg_trg_Curing_Light, function Trig_Curing_Light_Actions)
endfunction
