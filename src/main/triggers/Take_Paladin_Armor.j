trigger gg_trg_Take_Paladin_Armor = null

function Trig_Take_Paladin_Armor_Periodic_Wave_Move_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit target = LoadUnitHandle(udg_hash, h, 1)
    unit dammi = LoadUnitHandle(udg_hash, h, 4)
    real x
    real y
    real xt
    real yt
    real angle
    real dist
    real heal
    effect ef
    x = GetUnitX(dammi)
    y = GetUnitY(dammi)
    xt = GetUnitX(target)
    yt = GetUnitY(target)
    angle = bj_RADTODEG * Atan2(yt - y, xt - x)
    x = x + 17. * Cos(angle * bj_DEGTORAD)
    y = y + 17. * Sin(angle * bj_DEGTORAD)
    SetUnitPosition(dammi, x, y)
    dist = SquareRoot((xt - x) * (xt - x) + (yt - y) * (yt - y))
    if dist < 23. or GetUnitState(target, UNIT_STATE_LIFE) < .405 then
        SetUnitScale(dammi, .6, .6, .6)
        ef = LoadEffectHandle(udg_hash, h, 3)
        DestroyEffect(ef)
        if GetUnitState(target, UNIT_STATE_LIFE) > .405 then
            heal = LoadReal(udg_hash, h, 2)
            SetUnitState(target, UNIT_STATE_LIFE, GetUnitState(target, UNIT_STATE_LIFE) + heal)
            DestroyEffect(AddSpecialEffectTarget("Effects\\MegaHeal.mdx", target, "origin"))
            DestroyEffectWithWait(AddSpecialEffectTarget("Abilities\\Spells\\Human\\Heal\\HealTarget.mdl", target, "origin"), 2.)
        else
            DestroyEffect(AddSpecialEffect("Effects\\HolyPhoenixMissle.mdx", x, y))
        endif
        RemoveUnit(dammi)
        DestroyTimer(t)
        FlushChildHashtable(udg_hash, h)
    endif
endfunction

function Trig_Take_Paladin_Armor_Periodic_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit hero = LoadUnitHandle(udg_hash, h, 1)
    integer regen = LoadInteger(udg_hash, h, 2)
    item armor = LoadItemHandle(udg_hash, h, 3)
    integer newregen = R2I(GetUnitState(hero, UNIT_STATE_MAX_LIFE) * .01)
    real heal
    timer t2
    integer h2
    unit target
    group g
    group grup
    unit Picked
    unit dammi
    effect ef
    if armor != LoadItemHandle(udg_hash, GetHandleId(hero), $AD) or UnitHasItem(hero, armor) == false then
        SetUnitLifeAndManaRegeneration(hero, "life", -LoadInteger(udg_hash, h, 2))
        SaveInteger(udg_hash, h, 2, 0)
    endif
    if UnitHasItem(hero, armor) == false then
        SaveItemHandle(udg_hash, GetHandleId(hero), $AD, GetItemOfTypeFromUnitBJ(hero, 'I02P'))
    endif
    if GetUnitState(hero, UNIT_STATE_LIFE) > .405 and CountItemOfTypeOnUnit(hero, 'I02P') > 0 and armor == LoadItemHandle(udg_hash, GetHandleId(hero), $AD) then
        if regen != newregen then
            SetUnitLifeAndManaRegeneration(hero, "life", -regen)
            SetUnitLifeAndManaRegeneration(hero, "life", newregen)
            SaveInteger(udg_hash, h, 2, newregen)
        endif
        g = CreateGroup()
        grup = CreateGroup()
        GroupEnumUnitsInRange(g, GetUnitX(hero), GetUnitY(hero), 750., null)
        GroupRemoveUnit(g, hero)
        loop
            Picked = FirstOfGroup(g)
            exitwhen Picked == null
            if IsUnitAlly(Picked, GetOwningPlayer(hero)) and GetUnitState(Picked, UNIT_STATE_LIFE) < .99 * GetUnitState(Picked, UNIT_STATE_MAX_LIFE) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
                GroupAddUnit(grup, Picked)
            endif
            GroupRemoveUnit(g, Picked)
        endloop
        RandomUnitFromGroup(1, grup)
        GroupAddGroup(udg_GroupRandomUnitFromGroup, g)
        target = FirstOfGroup(udg_GroupRandomUnitFromGroup)
        if target == null then
            target = hero
        endif
        if target != null then
            t2 = CreateTimer()
            h2 = GetHandleId(t2)
            heal = 200. + GetHeroStr(hero, true)
            dammi = CreateUnit(GetOwningPlayer(hero), 'h00U', GetUnitX(hero), GetUnitY(hero), bj_RADTODEG * Atan2(GetUnitY(target) - GetUnitY(hero), GetUnitX(target) - GetUnitX(hero)))
            UnitAddAbility(dammi, 'Amrf')
            UnitRemoveAbility(dammi, 'Amrf')
            SetUnitFlyHeight(dammi, 50., .0)
            ef = AddSpecialEffectTarget("Effects\\HolyPhoenixMissle.mdx", dammi, "chest")
            SaveUnitHandle(udg_hash, h2, 1, target)
            SaveReal(udg_hash, h2, 2, heal)
            SaveEffectHandle(udg_hash, h2, 3, ef)
            SaveUnitHandle(udg_hash, h2, 4, dammi)
            TimerStart(t2, .03, true, function Trig_Take_Paladin_Armor_Periodic_Wave_Move_Actions)
        endif
        GroupClear(g)
        DestroyGroup(g)
    endif
    if CountItemOfTypeOnUnit(hero, 'I02P') <= 0 then
        DestroyTimer(t)
        FlushChildHashtable(udg_hash, h)
    endif
endfunction

function Trig_Take_Paladin_Armor_Actions
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    integer regen = 0
    unit hero = GetTriggerUnit()
    SaveUnitHandle(udg_hash, h, 1, hero)
    SaveInteger(udg_hash, h, 2, regen)
    SaveItemHandle(udg_hash, h, 3, GetManipulatedItem())
    SaveItemHandle(udg_hash, GetHandleId(hero), $AD, GetManipulatedItem())
    TimerStart(t, 5., true, function Trig_Take_Paladin_Armor_Periodic_Actions)
endfunction

function Trig_Take_Paladin_Armor_Conditions returns boolean
    return GetItemTypeId(GetManipulatedItem()) == 'I02P'
endfunction

function InitTrig_Take_Paladin_Armor
    integer index = 0
    gg_trg_Take_Paladin_Armor = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Take_Paladin_Armor, Player(index), EVENT_PLAYER_UNIT_PICKUP_ITEM, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Take_Paladin_Armor, Condition(function Trig_Take_Paladin_Armor_Conditions))
    TriggerAddAction(gg_trg_Take_Paladin_Armor, function Trig_Take_Paladin_Armor_Actions)
endfunction
