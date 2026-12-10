trigger gg_trg_Dwarf_Cannon = null

function Trig_Dwarf_Cannon_Move_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    integer order = GetUnitCurrentOrder(caster)
    integer orderId
    integer wait1 = LoadInteger(udg_hash, h, 20)
    unit dagger
    group gdamage
    real x
    real y
    real angle
    effect ef
    integer wait = LoadInteger(udg_hash, h, 19)
    player p
    real damage
    real stuntime
    group g
    unit Picked
    boolean dest = false
    orderId = $D0278
    if orderId == 0 then
        orderId = UnitId("channel")
    endif
    if order == orderId and wait1 > 0 then
        wait1 = wait1 - 1
        SaveInteger(udg_hash, h, 20, wait1)
        if wait1 == 0 then
            SetUnitTimeScale(caster, 1.)
            x = LoadReal(udg_hash, h, 4)
            y = LoadReal(udg_hash, h, 5)
            angle = LoadReal(udg_hash, h, 7)
            dagger = CreateUnit(GetOwningPlayer(caster), 'h00U', x, y, angle)
            ef = AddSpecialEffectTarget("Abilities\\Weapons\\Mortar\\MortarMissile.mdl", dagger, "origin")
            SetUnitX(dagger, x + 20. * Cos(angle * bj_DEGTORAD))
            SetUnitY(dagger, y + 20. * Sin(angle * bj_DEGTORAD))
            SetUnitTimeScale(dagger, 2.)
            SetUnitScale(dagger, 2., 2., 2.)
            SetUnitPathing(dagger, false)
            SetUnitFlyHeight(dagger, 50., .0)
            SaveUnitHandle(udg_hash, h, $A, dagger)
            SaveEffectHandle(udg_hash, h, $B, ef)
            ef = null
            dagger = null
            RemoveUnit(LoadUnitHandle(udg_hash, GetHandleId(caster), 'u'))
            SaveBoolean(udg_hash, h, 21, true)
        endif
    endif
    if order != orderId and wait1 > 0 and LoadBoolean(udg_hash, h, 21) == false then
        SetUnitTimeScale(caster, 1.)
        RemoveUnit(LoadUnitHandle(udg_hash, GetHandleId(caster), 'u'))
        dest = true
    endif
    if LoadBoolean(udg_hash, h, 21) and wait > 0 then
        wait = wait - 1
        SaveInteger(udg_hash, h, 19, wait)
        angle = LoadReal(udg_hash, h, 7)
        dagger = LoadUnitHandle(udg_hash, h, $A)
        gdamage = LoadGroupHandle(udg_hash, h, 2)
        p = GetOwningPlayer(caster)
        damage = LoadReal(udg_hash, h, 3)
        stuntime = LoadReal(udg_hash, h, 6)
        g = CreateGroup()
        SetUnitPosition(dagger, GetUnitX(dagger) + 50. * Cos(angle * bj_DEGTORAD), GetUnitY(dagger) + 50. * Sin(angle * bj_DEGTORAD))
        GroupEnumUnitsInRange(g, GetUnitX(dagger) + 50. * Cos(angle * bj_DEGTORAD), GetUnitY(dagger) + 50. * Sin(angle * bj_DEGTORAD), 200., null)
        loop
            Picked = FirstOfGroup(g)
            exitwhen Picked == null
            if IsUnitEnemy(Picked, p) and IsUnitInGroup(Picked, gdamage) == false and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\Rifle\\RifleImpact.mdl", Picked, "chest"))
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\GyroCopter\\GyroCopterImpact.mdl", Picked, "chest"))
                DestroyEffect(AddSpecialEffectTarget("Objects\\Spawnmodels\\Human\\HumanBlood\\HumanBloodPeasant.mdl", Picked, "origin"))
                StunUnitTimed(Picked, stuntime)
                GroupAddUnit(gdamage, Picked)
                UnitDamageTarget(caster, Picked, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
            endif
            GroupRemoveUnit(g, Picked)
        endloop
        SaveGroupHandle(udg_hash, h, 2, gdamage)
        GroupClear(g)
        DestroyGroup(g)
        dagger = null
        gdamage = null
    endif
    if LoadBoolean(udg_hash, h, 21) and wait <= 0 then
        dest = true
    endif
    if dest then
        gdamage = LoadGroupHandle(udg_hash, h, 2)
        GroupClear(gdamage)
        DestroyGroup(gdamage)
        dagger = LoadUnitHandle(udg_hash, h, $A)
        ef = LoadEffectHandle(udg_hash, h, $B)
        DestroyEffect(ef)
        DestroyEffect(AddSpecialEffect("Abilities\\Weapons\\Mortar\\MortarMissile.mdl", GetUnitX(dagger), GetUnitY(dagger)))
        KillUnit(dagger)
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    endif
endfunction

function Trig_Dwarf_Cannon_Actions
    unit caster = GetSpellAbilityUnit()
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    unit target = GetSpellTargetUnit()
    real angle
    group gdamage = CreateGroup()
    integer lvl = GetUnitAbilityLevel(caster, 'A0QU')
    real damage = 150. * lvl + 50.
    real stuntime = 1. + 1. * lvl
    location loc
    real tx
    real ty
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    SetUnitTimeScale(caster, .15)
    SetUnitAnimationByIndex(caster, 3)
    if target == null then
        loc = GetSpellTargetLoc()
        tx = GetLocationX(loc)
        ty = GetLocationY(loc)
    else
        tx = GetUnitX(target)
        ty = GetUnitY(target)
    endif
    angle = bj_RADTODEG * Atan2(ty - y, tx - x)
    AddProgressBar(caster, 200., 1., 1.5, false, true, 'u', $C0, $C0, $C0)
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveGroupHandle(udg_hash, h, 2, gdamage)
    SaveReal(udg_hash, h, 3, damage)
    SaveReal(udg_hash, h, 4, x)
    SaveReal(udg_hash, h, 5, y)
    SaveReal(udg_hash, h, 6, stuntime)
    SaveReal(udg_hash, h, 7, angle)
    SaveInteger(udg_hash, h, 9, lvl)
    SaveInteger(udg_hash, h, 19, 30)
    SaveInteger(udg_hash, h, 20, 50)
    SaveBoolean(udg_hash, h, 21, false)
    TimerStart(t, .03, true, function Trig_Dwarf_Cannon_Move_Actions)
    RemoveLocation(loc)
endfunction

function Trig_Dwarf_Cannon_Conditions returns boolean
    return GetSpellAbilityId() == 'A0QU'
endfunction

function InitTrig_Dwarf_Cannon
    integer index = 0
    gg_trg_Dwarf_Cannon = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Dwarf_Cannon, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Dwarf_Cannon, Condition(function Trig_Dwarf_Cannon_Conditions))
    TriggerAddAction(gg_trg_Dwarf_Cannon, function Trig_Dwarf_Cannon_Actions)
endfunction
