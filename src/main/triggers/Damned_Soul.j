trigger gg_trg_Damned_Soul = null

function Trig_Damned_Soul_move_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit soul = LoadUnitHandle(udg_hash, h, 1)
    group g = LoadGroupHandle(udg_hash, h, 2)
    real damage = LoadReal(udg_hash, h, 3)
    real angle = LoadReal(udg_hash, h, 4)
    integer wait = LoadInteger(udg_hash, h, 5)
    unit caster = LoadUnitHandle(udg_hash, h, 6)
    player p = GetOwningPlayer(caster)
    real x = GetUnitX(soul) + 14. * Cos(angle * bj_DEGTORAD)
    real y = GetUnitY(soul) + 14. * Sin(angle * bj_DEGTORAD)
    effect ef
    group grup = CreateGroup()
    unit Picked
    unit dammi
    if wait > 0 then
        wait = wait - 1
        SaveInteger(udg_hash, h, 5, wait)
        if IsTerrainPathable(x, y, PATHING_TYPE_FLYABILITY) == false then
            SetUnitPosition(soul, x, y)
        endif
        GroupEnumUnitsInRange(grup, x, y, 125., null)
        loop
            Picked = FirstOfGroup(grup)
            exitwhen Picked == null
            if IsUnitInGroup(Picked, udg_PortalCastersMagi) == false and IsUnitEnemy(Picked, p) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitInGroup(Picked, g) == false and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and GetUnitTypeId(Picked) != 'h00U' then
                UnitDamageTarget(caster, Picked, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
                dammi = CreateUnit(p, 'h00U', x, y, .0)
                UnitApplyTimedLife(dammi, 'BTLF', .5)
                UnitAddAbility(dammi, 'A0OA')
                IssueTargetOrderById(dammi, $D02BC, Picked)
                dammi = null
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\GargoyleMissile\\GargoyleMissile.mdl", Picked, "chest"))
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Undead\\DeathCoil\\DeathCoilSpecialArt.mdl", Picked, "origin"))
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Undead\\CarrionSwarm\\CarrionSwarmDamage.mdl", Picked, "chest"))
                GroupAddUnit(g, Picked)
            endif
            GroupRemoveUnit(grup, Picked)
        endloop
        SaveGroupHandle(udg_hash, h, 2, g)
    else
        dammi = CreateUnit(p, 'h00U', x, y, .0)
        UnitApplyTimedLife(dammi, 'BTLF', 2.5)
        UnitAddAbility(dammi, 'Amrf')
        UnitRemoveAbility(dammi, 'Amrf')
        SetUnitScale(dammi, 1.2, 1.2, 1.2)
        DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Undead\\Possession\\PossessionMissile.mdl", dammi, "origin"))
        DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Undead\\DeathCoil\\DeathCoilSpecialArt.mdl", x, y))
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
        ef = LoadEffectHandle(udg_hash, h, 7)
        DestroyEffect(ef)
        KillUnit(soul)
        RemoveUnit(soul)
        GroupClear(g)
        DestroyGroup(g)
    endif
    GroupClear(grup)
    DestroyGroup(grup)
endfunction

function Trig_Damned_Soul_Actions
    unit caster = GetSpellAbilityUnit()
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    location loc
    real xt
    real yt
    unit soul
    group g = CreateGroup()
    real damage = 50.
    integer wait = 50
    effect ef
    real angle
    if GetSpellTargetUnit() == null then
        loc = GetSpellTargetLoc()
        xt = GetLocationX(loc)
        yt = GetLocationY(loc)
        RemoveLocation(loc)
    else
        xt = GetUnitX(GetSpellTargetUnit())
        yt = GetUnitY(GetSpellTargetUnit())
    endif
    angle = bj_RADTODEG * Atan2(yt - y, xt - x)
    soul = CreateUnit(GetOwningPlayer(caster), 'h00U', x, y, angle)
    ef = AddSpecialEffectTarget("Abilities\\Spells\\Undead\\Possession\\PossessionMissile.mdl", soul, "origin")
    UnitAddAbility(soul, 'Amrf')
    UnitRemoveAbility(soul, 'Amrf')
    SetUnitScale(soul, 1.2, 1.2, 1.2)
    SetUnitFlyHeight(soul, 80, .0)
    SaveUnitHandle(udg_hash, h, 1, soul)
    SaveGroupHandle(udg_hash, h, 2, g)
    SaveReal(udg_hash, h, 3, damage)
    SaveReal(udg_hash, h, 4, angle)
    SaveInteger(udg_hash, h, 5, wait)
    SaveUnitHandle(udg_hash, h, 6, caster)
    SaveEffectHandle(udg_hash, h, 7, ef)
    TimerStart(t, .03, true, function Trig_Damned_Soul_move_Actions)
endfunction

function Trig_Damned_Soul_Conditions returns boolean
    return GetSpellAbilityId() == 'A0O9'
endfunction

function InitTrig_Damned_Soul
    integer index = 0
    gg_trg_Damned_Soul = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Damned_Soul, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Damned_Soul, Condition(function Trig_Damned_Soul_Conditions))
    TriggerAddAction(gg_trg_Damned_Soul, function Trig_Damned_Soul_Actions)
endfunction
