trigger gg_trg_Axe_Throw = null

function Trig_Axe_Throw_move_2
    KillDestructable(GetEnumDestructable())
endfunction

function Trig_Axe_Throw_move_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit axe = LoadUnitHandle(udg_hash, h, 1)
    group g = LoadGroupHandle(udg_hash, h, 2)
    real damage = LoadReal(udg_hash, h, 3)
    unit caster = LoadUnitHandle(udg_hash, h, 6)
    player p = GetOwningPlayer(caster)
    integer wait = LoadInteger(udg_hash, h, 5)
    real x = GetUnitX(axe) + 32. * Cos(GetUnitFacing(axe) * bj_DEGTORAD)
    real y = GetUnitY(axe) + 32. * Sin(GetUnitFacing(axe) * bj_DEGTORAD)
    rect r = Rect(x - 130., y - 130., x + 130., y + 130.)
    group grup = CreateGroup()
    unit Picked
    unit dammi
    if wait > 0 then
        wait = wait - 1
        SaveInteger(udg_hash, h, 5, wait)
        EnumDestructablesInRect(r, null, function Trig_Axe_Throw_move_2)
        if IsTerrainPathable(x, y, PATHING_TYPE_FLYABILITY) == false then
            SetUnitPosition(axe, x, y)
        endif
        if wait == 20 or wait == 16 or wait == $C or wait == 8 or wait == 4 then
            DestroyEffect(AddSpecialEffect("Objects\\Spawnmodels\\Undead\\ImpaleTargetDust\\ImpaleTargetDust.mdl", x, y))
        endif
        GroupEnumUnitsInRange(grup, x, y, '}', null)
        loop
            Picked = FirstOfGroup(grup)
            exitwhen Picked == null
            if IsUnitEnemy(Picked, GetOwningPlayer(axe)) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitInGroup(Picked, g) == false and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and GetUnitTypeId(Picked) != 'h00U' then
                UnitDamageTarget(caster, Picked, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
                dammi = CreateUnit(p, 'h00U', x, y, .0)
                UnitApplyTimedLife(dammi, 'BTLF', .5)
                UnitAddAbility(dammi, 'A0F1')
                IssueTargetOrderById(dammi, $D007F, Picked)
                dammi = null
                DestroyEffect(AddSpecialEffectTarget("Objects\\Spawnmodels\\Human\\HumanBlood\\HumanBloodPriest.mdl", Picked, "chest"))
                GroupAddUnit(g, Picked)
            endif
            GroupRemoveUnit(grup, Picked)
        endloop
        SaveGroupHandle(udg_hash, h, 2, g)
    else
        DestroyEffect(AddSpecialEffect("Abilities\\Weapons\\AncientProtectorMissile\\AncientProtectorMissile.mdl", x, y))
        DestroyEffect(AddSpecialEffect("Objects\\Spawnmodels\\Undead\\ImpaleTargetDust\\ImpaleTargetDust.mdl", x, y))
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
        KillUnit(axe)
        RemoveUnit(dammi)
        GroupClear(g)
        DestroyGroup(g)
    endif
    DestroyGroup(grup)
    RemoveRect(r)
endfunction

function Trig_Axe_Throw_Actions
    unit caster = GetSpellAbilityUnit()
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    location loc
    real xt
    real yt
    unit axe
    group g = CreateGroup()
    real damage3 = 10. + 50. * I2R(GetUnitAbilityLevel(caster, 'A0B1'))
    real damage2 = I2R(udg_DrenorBugaiRage) / 3.
    real damage = (1. + .2 * I2R(GetUnitAbilityLevel(caster, 'A0AZ'))) * (damage2 + damage3)
    integer wait = 20
    if GetSpellTargetUnit() == null then
        loc = GetSpellTargetLoc()
        xt = GetLocationX(loc)
        yt = GetLocationY(loc)
        RemoveLocation(loc)
    else
        xt = GetUnitX(GetSpellTargetUnit())
        yt = GetUnitY(GetSpellTargetUnit())
    endif
    if udg_DrenorBugaiRage <= '}' * GetUnitAbilityLevel(caster, 'A0B2') + 75 * GetUnitAbilityLevel(caster, 'A0AZ') - 30 then
        udg_DrenorBugaiRage = udg_DrenorBugaiRage + 30
        SetAttackSpeedAbilityLevel(udg_GrorTar, 6)
    endif
    DisableTrigger(gg_trg_Sniatie_Rage)
    TimerStart(udg_GrogTarRageTimer, 4., false, null)
    axe = CreateUnit(GetOwningPlayer(caster), 'h01J', x, y, bj_RADTODEG * Atan2(yt - y, xt - x))
    UnitAddAbility(axe, 'Amrf')
    UnitRemoveAbility(axe, 'Amrf')
    SetUnitTimeScale(axe, 2.5)
    SetUnitFlyHeight(axe, 15., 80.)
    SaveUnitHandle(udg_hash, h, 1, axe)
    SaveGroupHandle(udg_hash, h, 2, g)
    SaveReal(udg_hash, h, 3, damage)
    SaveInteger(udg_hash, h, 5, wait)
    SaveUnitHandle(udg_hash, h, 6, caster)
    TimerStart(t, .03, true, function Trig_Axe_Throw_move_Actions)
endfunction

function Trig_Axe_Throw_Conditions returns boolean
    return GetSpellAbilityId() == 'A0B1'
endfunction

function InitTrig_Axe_Throw
    integer index = 0
    gg_trg_Axe_Throw = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Axe_Throw, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Axe_Throw, Condition(function Trig_Axe_Throw_Conditions))
    TriggerAddAction(gg_trg_Axe_Throw, function Trig_Axe_Throw_Actions)
endfunction
