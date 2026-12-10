trigger gg_trg_Power_of_Lightnings = null

function Trig_Power_of_Lightnings_periodic_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit ward = LoadUnitHandle(udg_hash, h, $A)
    real x = GetUnitX(ward)
    real y = GetUnitY(ward)
    integer stage = LoadInteger(udg_hash, h, $B)
    integer adddamage = LoadInteger(udg_hash, h, 18)
    integer addas = LoadInteger(udg_hash, h, 19)
    unit array target
    effect array ef
    real tx
    real ty
    lightning array l
    integer second = LoadInteger(udg_hash, h, $D)
    integer lop = 1
    effect wef
    integer count = LoadInteger(udg_hash, h, $F)
    boolean destroy = false
    location locwardz = GetUnitLoc(ward)
    location locz
    loop
        exitwhen lop > count
        target[lop] = LoadUnitHandle(udg_hash, h, lop)
        l[lop] = LoadLightningHandle(udg_hash, h, 3 + lop)
        lop = lop + 1
    endloop
    lop = 1
    if stage >= 25 then
        stage = 0
        second = second + 1
        SaveInteger(udg_hash, h, $D, second)
        loop
            exitwhen lop > count
            SetAttackAbilityLevel(target[lop], adddamage)
            SetAttackSpeedAbilityLevel(target[lop], addas)
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\FarseerMissile\\FarseerMissile.mdl", target[lop], "weapon"))
            lop = lop + 1
        endloop
    else
        stage = stage + 1
        lop = 1
        loop
            exitwhen lop > count
            if target[lop] != null then
                tx = GetUnitX(target[lop]) - x
                ty = GetUnitY(target[lop]) - y
                if SquareRoot(tx * tx + ty * ty) < 500 and GetUnitState(target[lop], UNIT_STATE_LIFE) > .405 and second < $F then
                    locz = GetUnitLoc(target[lop])
                    MoveLightningEx(l[lop], true, x, y, 150. + GetLocationZ(locwardz), GetUnitX(target[lop]), GetUnitY(target[lop]), GetUnitFlyHeight(target[lop]) + 60. + GetLocationZ(locz))
                    RemoveLocation(locz)
                    locz = null
                else
                    destroy = true
                endif
            endif
            lop = lop + 1
        endloop
    endif
    if destroy then
        lop = 1
        wef = LoadEffectHandle(udg_hash, h, $E)
        DestroyEffect(wef)
        KillUnit(ward)
        loop
            exitwhen lop > count
            SetAttackAbilityLevel(target[lop], -1 * adddamage * second)
            SetAttackSpeedAbilityLevel(target[lop], -second * addas)
            ef[lop] = LoadEffectHandle(udg_hash, h, 6 + lop)
            DestroyEffect(ef[lop])
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\FarseerMissile\\FarseerMissile.mdl", target[lop], "weapon"))
            DestroyLightning(l[lop])
            ef[lop] = null
            lop = lop + 1
        endloop
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    endif
    SaveInteger(udg_hash, h, $B, stage)
    lop = 1
    loop
        exitwhen lop > count
        target[lop] = null
        l[lop] = null
        lop = lop + 1
    endloop
    RemoveLocation(locwardz)
endfunction

function Trig_Power_of_Lightnings_Actions
    unit caster = GetSpellAbilityUnit()
    location loc = GetSpellTargetLoc()
    real x = GetLocationX(loc)
    real y = GetLocationY(loc)
    unit ward = CreateUnit(GetOwningPlayer(caster), 'h00U', x, y, GetRandomReal(.0, 360.))
    unit array target
    lightning array l
    integer lop = 1
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    group g = CreateGroup()
    group grup = CreateGroup()
    unit Picked
    integer stage = 0
    integer second = 0
    integer bonus = 2 + GetUnitAbilityLevel(caster, 'A07O')
    effect array ef
    effect wef = AddSpecialEffectTarget("Abilities\\Weapons\\FarseerMissile\\FarseerMissile.mdl", ward, "chest")
    integer count = R2I(I2R(GetUnitAbilityLevel(caster, 'A07O')) / 2 + .5)
    location locz
    integer adddamage = 2 + GetUnitAbilityLevel(caster, 'A07O')
    integer addas = R2I(adddamage / 2)
    UnitAddAbility(ward, 'Amrf')
    UnitRemoveAbility(ward, 'Amrf')
    SetUnitFlyHeight(ward, 50., .0)
    SetUnitScale(ward, 2.5, 2.5, 2.5)
    GroupEnumUnitsInRange(g, x, y, 450., null)
    loop
        Picked = FirstOfGroup(g)
        exitwhen Picked == null
        if IsUnitAlly(Picked, GetOwningPlayer(caster)) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and GetUnitTypeId(Picked) != 'h00U' then
            GroupAddUnit(grup, Picked)
        endif
        GroupRemoveUnit(g, Picked)
    endloop
    RandomUnitFromGroup(R2I(I2R(GetUnitAbilityLevel(caster, 'A07O')) / 2 + .5), grup)
    loop
        exitwhen lop > count
        target[lop] = FirstOfGroup(udg_GroupRandomUnitFromGroup)
        if target[lop] != null then
            locz = GetUnitLoc(target[lop])
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\FarseerMissile\\FarseerMissile.mdl", target[lop], "chest"))
            ef[lop] = AddSpecialEffectTarget("Abilities\\Weapons\\FarseerMissile\\FarseerMissile.mdl", target[lop], "weapon")
            l[lop] = AddLightningEx("CLPB", true, x, y, 150. + GetLocationZ(loc), GetUnitX(target[lop]), GetUnitY(target[lop]), GetUnitFlyHeight(target[lop]) + 50. + GetLocationZ(locz))
            SaveUnitHandle(udg_hash, h, lop, target[lop])
            SaveLightningHandle(udg_hash, h, lop + 3, l[lop])
            SaveEffectHandle(udg_hash, h, lop + 6, ef[lop])
            RemoveLocation(locz)
            locz = null
        endif
        GroupRemoveUnit(udg_GroupRandomUnitFromGroup, target[lop])
        lop = lop + 1
    endloop
    SaveUnitHandle(udg_hash, h, $A, ward)
    SaveInteger(udg_hash, h, $B, stage)
    SaveInteger(udg_hash, h, $C, bonus)
    SaveInteger(udg_hash, h, $D, second)
    SaveEffectHandle(udg_hash, h, $E, wef)
    SaveInteger(udg_hash, h, $F, count)
    SaveInteger(udg_hash, h, 18, adddamage)
    SaveInteger(udg_hash, h, 19, addas)
    TimerStart(t, .04, true, function Trig_Power_of_Lightnings_periodic_Actions)
    lop = 1
    loop
        exitwhen lop > count
        target[lop] = null
        l[lop] = null
        ef[lop] = null
        lop = lop + 1
    endloop
    RemoveLocation(loc)
    GroupClear(g)
    DestroyGroup(g)
    GroupClear(grup)
    DestroyGroup(grup)
endfunction

function Trig_Power_of_Lightnings_Conditions returns boolean
    return GetSpellAbilityId() == 'A07O'
endfunction

function InitTrig_Power_of_Lightnings
    integer index = 0
    gg_trg_Power_of_Lightnings = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Power_of_Lightnings, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Power_of_Lightnings, Condition(function Trig_Power_of_Lightnings_Conditions))
    TriggerAddAction(gg_trg_Power_of_Lightnings, function Trig_Power_of_Lightnings_Actions)
endfunction
