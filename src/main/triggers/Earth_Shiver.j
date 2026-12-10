trigger gg_trg_Earth_Shiver = null

function Trig_Boulder_Earth_Shiver_Dest_Actions
    KillDestructable(GetEnumDestructable())
endfunction

function Trig_Boulder_Earth_Shiver_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    group gdamage = LoadGroupHandle(udg_hash, h, 2)
    real damage = LoadReal(udg_hash, h, 3)
    real xt = LoadReal(udg_hash, h, 4)
    real yt = LoadReal(udg_hash, h, 5)
    unit dammief = LoadUnitHandle(udg_hash, h, 6)
    unit Picked
    rect r = Rect(xt - 325., yt - 325., xt + 325., yt + 325.)
    EnumDestructablesInRect(r, null, function Trig_Boulder_Earth_Shiver_Dest_Actions)
    loop
        Picked = FirstOfGroup(gdamage)
        exitwhen Picked == null
        if GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\AncientProtectorMissile\\AncientProtectorMissile.mdl", Picked, "chest"))
            UnitDamageTarget(caster, Picked, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
        endif
        GroupRemoveUnit(gdamage, Picked)
    endloop
    RemoveUnit(dammief)
    GroupClear(gdamage)
    DestroyGroup(gdamage)
    RemoveRect(r)
    FlushChildHashtable(udg_hash, h)
    DestroyTimer(t)
endfunction

function Trig_Earth_Shiver_Actions
    unit caster = GetSpellAbilityUnit()
    player p = GetOwningPlayer(caster)
    location loc = GetSpellTargetLoc()
    real xt = GetLocationX(loc)
    real yt = GetLocationY(loc)
    integer lvl = GetUnitAbilityLevel(caster, 'A0ML')
    real damage = (30. * lvl + GetUnitState(caster, UNIT_STATE_MAX_LIFE) * (.01 + .01 * lvl)) / 2
    real time = 1.
    real stuntime = time + .5
    real height = 350.
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    group g = CreateGroup()
    group gdamage = CreateGroup()
    unit Picked
    rect r = Rect(xt - 325., yt - 325., xt + 325., yt + 325.)
    unit dammief = CreateUnit(p, 'h00U', xt, yt, .0)
    SetUnitScale(dammief, 2., 2., 2.)
    DestroyEffect(AddSpecialEffectTarget("Effects\\Stonespear.mdl", dammief, "origin"))
    EnumDestructablesInRect(r, null, function Trig_Boulder_Earth_Shiver_Dest_Actions)
    GroupEnumUnitsInRange(g, xt, yt, 325., null)
    loop
        Picked = FirstOfGroup(g)
        exitwhen Picked == null
        if IsUnitEnemy(Picked, p) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
            DestroyEffect(AddSpecialEffect("Effects\\Stonespear.mdl", GetUnitX(Picked), GetUnitY(Picked)))
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\AncientProtectorMissile\\AncientProtectorMissile.mdl", Picked, "chest"))
            StunUnitTimed(Picked, stuntime)
            UnitDamageTarget(caster, Picked, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
            MoveUnit(Picked, time, .0, .0, .0, height, false)
            GroupAddUnit(gdamage, Picked)
        endif
        GroupRemoveUnit(g, Picked)
    endloop
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveGroupHandle(udg_hash, h, 2, gdamage)
    SaveReal(udg_hash, h, 3, damage)
    SaveReal(udg_hash, h, 4, xt)
    SaveReal(udg_hash, h, 5, yt)
    SaveUnitHandle(udg_hash, h, 6, dammief)
    TimerStart(t, time, false, function Trig_Boulder_Earth_Shiver_Actions)
    RemoveLocation(loc)
    RemoveRect(r)
    GroupClear(g)
    DestroyGroup(g)
endfunction

function Trig_Earth_Shiver_Conditions returns boolean
    return GetSpellAbilityId() == 'A0ML'
endfunction

function InitTrig_Earth_Shiver
    integer index = 0
    gg_trg_Earth_Shiver = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Earth_Shiver, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Earth_Shiver, Condition(function Trig_Earth_Shiver_Conditions))
    TriggerAddAction(gg_trg_Earth_Shiver, function Trig_Earth_Shiver_Actions)
endfunction
