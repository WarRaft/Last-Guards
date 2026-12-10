trigger gg_trg_Chain_Lightning = null

function Trig_Remove_Lightning_From_Chain_Lightning_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit Picked = LoadUnitHandle(udg_hash, h, 1)
    integer wait = LoadInteger(udg_hash, h, 2)
    unit damaged = LoadUnitHandle(udg_hash, h, 3)
    lightning l = LoadLightningHandle(udg_hash, h, 4)
    location locr = GetUnitLoc(damaged)
    location locd = GetUnitLoc(Picked)
    wait = wait - 1
    SaveInteger(udg_hash, h, 2, wait)
    if LoadInteger(udg_hash, h, 5) == $E4 then
        MoveLightningEx(l, true, GetUnitX(damaged) + 75. * Cos(LoadReal(udg_hash, h, 6) * bj_DEGTORAD), GetUnitY(damaged) + 75. * Sin(LoadReal(udg_hash, h, 6) * bj_DEGTORAD), GetUnitFlyHeight(damaged) + 100. + GetLocationZ(locr), GetUnitX(Picked), GetUnitY(Picked), GetUnitFlyHeight(Picked) + 25. + GetLocationZ(locd))
    else
        MoveLightningEx(l, true, GetUnitX(damaged), GetUnitY(damaged), GetUnitFlyHeight(damaged) + 25. + GetLocationZ(locr), GetUnitX(Picked), GetUnitY(Picked), GetUnitFlyHeight(Picked) + 25. + GetLocationZ(locd))
    endif
    if wait <= 0 then
        DestroyLightning(l)
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    endif
    RemoveLocation(locr)
    RemoveLocation(locd)
endfunction

function Trig_Chain_Lightning_Move_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    real damage = LoadReal(udg_hash, h, 2)
    unit target = LoadUnitHandle(udg_hash, h, 8)
    integer count = LoadInteger(udg_hash, h, 5)
    group gdamage = LoadGroupHandle(udg_hash, h, $E)
    unit target2
    player p = GetOwningPlayer(caster)
    group g
    group grup
    unit Picked
    timer t2
    integer h2
    boolean destroy = false
    location locr
    lightning l
    location locd
    if count > 0 then
        count = count - 1
        SaveInteger(udg_hash, h, 5, count)
        g = CreateGroup()
        grup = CreateGroup()
        GroupEnumUnitsInRange(g, GetUnitX(target), GetUnitY(target), 500., null)
        loop
            Picked = FirstOfGroup(g)
            exitwhen Picked == null
            if IsUnitEnemy(Picked, p) and IsUnitInGroup(Picked, gdamage) == false and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
                GroupAddUnit(grup, Picked)
            endif
            GroupRemoveUnit(g, Picked)
        endloop
        RandomUnitFromGroup(1, grup)
        GroupAddGroup(udg_GroupRandomUnitFromGroup, g)
        target2 = FirstOfGroup(udg_GroupRandomUnitFromGroup)
        if target2 != null then
            DestroyEffect(AddSpecialEffectTarget("Effects\\EMPBomb.mdx", target2, "chest"))
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Orc\\LightningBolt\\LightningBoltMissile.mdl", target2, "chest"))
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\Bolt\\BoltImpact.mdl", target2, "origin"))
            UnitDamageTarget(caster, target2, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
            GroupAddUnit(gdamage, target2)
            t2 = CreateTimer()
            h2 = GetHandleId(t2)
            SaveUnitHandle(udg_hash, h2, 1, target2)
            SaveInteger(udg_hash, h2, 2, $F)
            SaveUnitHandle(udg_hash, h2, 3, target)
            locr = GetUnitLoc(target)
            locd = GetUnitLoc(target2)
            l = AddLightningEx("CLPB", true, GetUnitX(target), GetUnitY(target), GetUnitFlyHeight(target) + 25. + GetLocationZ(locr), GetUnitX(target2), GetUnitY(target2), GetUnitFlyHeight(target2) + 25. + GetLocationZ(locd))
            SaveLightningHandle(udg_hash, h2, 4, l)
            RemoveLocation(locr)
            RemoveLocation(locd)
            TimerStart(t2, .04, true, function Trig_Remove_Lightning_From_Chain_Lightning_Actions)
            SaveUnitHandle(udg_hash, h, 8, target2)
        else
            destroy = true
        endif
        SaveGroupHandle(udg_hash, h, $E, gdamage)
        GroupClear(g)
        DestroyGroup(g)
        GroupClear(grup)
        DestroyGroup(grup)
    else
        destroy = true
    endif
    if destroy then
        GroupClear(gdamage)
        DestroyGroup(gdamage)
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    endif
endfunction

function Trig_Chain_Lightning_Actions
    unit caster = GetSpellAbilityUnit()
    unit target = GetSpellTargetUnit()
    integer lvl = GetUnitAbilityLevel(caster, 'A0PP')
    real damage = $A + 40 * lvl + GetHeroInt(caster, true) * (.3 + .2 * lvl)
    integer count = 8 + lvl * 2 - 1
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    group gdamage = CreateGroup()
    location locr
    lightning l
    location locd
    timer t2
    integer h2
    real angle = bj_RADTODEG * Atan2(GetUnitY(target) - GetUnitY(caster), GetUnitX(target) - GetUnitX(caster))
    DestroyEffect(AddSpecialEffectTarget("Effects\\EMPBomb.mdx", target, "chest"))
    DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Orc\\LightningBolt\\LightningBoltMissile.mdl", target, "chest"))
    DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\Bolt\\BoltImpact.mdl", target, "origin"))
    UnitDamageTarget(caster, target, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
    GroupAddUnit(gdamage, target)
    t2 = CreateTimer()
    h2 = GetHandleId(t2)
    SaveUnitHandle(udg_hash, h2, 1, target)
    SaveInteger(udg_hash, h2, 2, $F)
    SaveUnitHandle(udg_hash, h2, 3, caster)
    SaveInteger(udg_hash, h2, 5, $E4)
    SaveReal(udg_hash, h2, 6, angle)
    locr = GetUnitLoc(caster)
    locd = GetUnitLoc(target)
    l = AddLightningEx("CLPB", true, GetUnitX(caster) + 75. * Cos(angle * bj_DEGTORAD), GetUnitY(caster) + 75. * Sin(angle * bj_DEGTORAD), GetUnitFlyHeight(caster) + 100. + GetLocationZ(locr), GetUnitX(target), GetUnitY(target), GetUnitFlyHeight(target) + 25. + GetLocationZ(locd))
    SaveLightningHandle(udg_hash, h2, 4, l)
    RemoveLocation(locr)
    RemoveLocation(locd)
    TimerStart(t2, .04, true, function Trig_Remove_Lightning_From_Chain_Lightning_Actions)
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveReal(udg_hash, h, 2, damage)
    SaveInteger(udg_hash, h, 5, count)
    SaveUnitHandle(udg_hash, h, 8, target)
    SaveGroupHandle(udg_hash, h, $E, gdamage)
    SaveBoolean(udg_hash, h, $F, true)
    TimerStart(t, .3, true, function Trig_Chain_Lightning_Move_Actions)
endfunction

function Trig_Chain_Lightning_Conditions returns boolean
    return GetSpellAbilityId() == 'A0PP'
endfunction

function InitTrig_Chain_Lightning
    integer index = 0
    gg_trg_Chain_Lightning = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Chain_Lightning, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Chain_Lightning, Condition(function Trig_Chain_Lightning_Conditions))
    TriggerAddAction(gg_trg_Chain_Lightning, function Trig_Chain_Lightning_Actions)
endfunction
