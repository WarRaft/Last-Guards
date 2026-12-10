trigger gg_trg_ZombieExploadDeath = null

function Trig_ZombieExploadDeathMove_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit meat = LoadUnitHandle(udg_hash, h, 1)
    unit target = LoadUnitHandle(udg_hash, h, 2)
    effect ef
    real xm = GetUnitX(meat)
    real ym = GetUnitY(meat)
    real xt = GetUnitX(target)
    real yt = GetUnitY(target)
    real angle = bj_RADTODEG * Atan2(yt - ym, xt - xm)
    real dist = SquareRoot((xt - xm) * (xt - xm) + (yt - ym) * (yt - ym))
    if dist < 20. or GetUnitState(target, UNIT_STATE_LIFE) < .405 then
        if GetOwningPlayer(meat) == GetOwningPlayer(target) then
            SetUnitState(target, UNIT_STATE_LIFE, GetUnitState(target, UNIT_STATE_LIFE) + 60.)
        else
            SetUnitState(target, UNIT_STATE_LIFE, GetUnitState(target, UNIT_STATE_LIFE) - 25.)
        endif
        ef = LoadEffectHandle(udg_hash, h, 3)
        DestroyEffect(ef)
        KillUnit(meat)
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    else
        if IsTerrainPathable(xm + 20. * Cos(angle * bj_DEGTORAD), ym + 20. * Sin(angle * bj_DEGTORAD), PATHING_TYPE_FLYABILITY) == false then
            SetUnitPosition(meat, xm + 20. * Cos(angle * bj_DEGTORAD), ym + 20. * Sin(angle * bj_DEGTORAD))
        endif
    endif
endfunction

function Trig_ZombieExploadDeath_Actions
    unit zomb = GetDyingUnit()
    real x = GetUnitX(zomb)
    real y = GetUnitY(zomb)
    player p = GetOwningPlayer(zomb)
    timer t
    integer h
    group g = CreateGroup()
    group grup = CreateGroup()
    unit Picked
    integer count = 0
    unit meat
    effect ef
    DestroyEffect(AddSpecialEffect("Objects\\Spawnmodels\\Demon\\DemonLargeDeathExplode\\DemonLargeDeathExplode.mdl", x, y))
    GroupEnumUnitsInRange(g, x, y, 325., null)
    loop
        Picked = FirstOfGroup(g)
        exitwhen Picked == null or count > 3
        if GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
            GroupAddUnit(grup, Picked)
            count = count + 1
        endif
        GroupRemoveUnit(g, Picked)
    endloop
    RandomUnitFromGroup(3, grup)
    GroupClear(g)
    GroupAddGroup(udg_GroupRandomUnitFromGroup, g)
    Picked = null
    loop
        Picked = FirstOfGroup(g)
        exitwhen Picked == null
        meat = CreateUnit(p, 'h00U', x, y, .0)
        SetUnitTimeScale(meat, 2.)
        ef = AddSpecialEffectTarget("Abilities\\Weapons\\MeatwagonMissile\\MeatwagonMissile.mdl", meat, "chest")
        t = CreateTimer()
        h = GetHandleId(t)
        SaveUnitHandle(udg_hash, h, 1, meat)
        SaveUnitHandle(udg_hash, h, 2, Picked)
        SaveEffectHandle(udg_hash, h, 3, ef)
        TimerStart(t, .04, true, function Trig_ZombieExploadDeathMove_Actions)
        ef = null
        t = null
        meat = null
        GroupRemoveUnit(g, Picked)
    endloop
    GroupClear(g)
    DestroyGroup(g)
    GroupClear(grup)
    DestroyGroup(grup)
endfunction

function Trig_ZombieExploadDeath_Conditions returns boolean
    return GetUnitTypeId(GetDyingUnit()) == 'n00H' and GetRandomInt(1, $A) <= 5
endfunction

function InitTrig_ZombieExploadDeath
    integer index = 0
    gg_trg_ZombieExploadDeath = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_ZombieExploadDeath, Player(index), EVENT_PLAYER_UNIT_DEATH, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_ZombieExploadDeath, Condition(function Trig_ZombieExploadDeath_Conditions))
    TriggerAddAction(gg_trg_ZombieExploadDeath, function Trig_ZombieExploadDeath_Actions)
endfunction
